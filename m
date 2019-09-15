From: "mawis" <mawis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitLab service doesn't work on 19.09 if deployed by NixOps
Date: Sun, 15 Sep 2019 18:35:16 +0000
Message-ID: <68841.c531588785@nixpkgs.nixlore.dev>
In-Reply-To: <68841@nixpkgs.nixlore.dev>
References: <68841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68841#issuecomment-531588785
X-GitHub-Login: mawis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, it is working now again and I will close this issue. For reference I will document below what I had to do to get it working again.

**I had to tweak some configuration settings. The following changes where quite clear because the existing configuration keys didn't exist anymore and I noticed fast, that I have to add a `File` to the end of the keys:**
* `services.gitlab.databasePassword(File)`
* `services.gitlab.initialRootPassword(File)`
* `services.gitlab.secrets.*(File)`

I'm deploying these files now with NixOps [`deployment.keys` feature](https://nixos.org/nixops/manual/#idm140737322342384). I had to take care, that it's not sufficient that these files are accessible by the user running gitlab (`git` in my case), but this user also needs to have access to the folder I deploy the keys to. In case of NixOps I had to add the `git` user to the `keys` group: `users.extraUsers.git.extraGroups = [ "keys" ];`

**Problems harder to find (for me):**
* The default setting of `services.gitlab.databaseHost` changed from `127.0.0.1` to empty. I think for postgres this means connection over a Unix socket. This didn't work for me as I only allow the user `postgres` to access the database over a Unix socket. So I needed to configure `services.gitlab.databaseHost` explicitly to `127.0.0.1` now.
* My database user was `gitlab` while the system user was `git` which worked quite well in NixOS 19.03, but actually I didn't know that the database was accessed by `gitlab`. When deploying the configuration I got an error by the gitlab service expression, that `services.gitlab.user` and `services.gitlab.databaseUsername` must be the same. I did notice that the default for `databaseUsername` is `gitlab` so I changed it to `git` which I was expecting to be the database user I was using. Actually this user was also the owner of `gitlab` database on my PostgreSQL server, but `git` had a different password than `gitlab` had. So gitlab couldn't connect to the database. After changing the database password of the `git` user in PostgreSQL I finally git gitlab running again.

From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME breaks in 17.03 stable
Date: Sat, 01 Apr 2017 12:33:23 +0000
Message-ID: <24529.c290917439@nixpkgs.nixlore.dev>
In-Reply-To: <24529@nixpkgs.nixlore.dev>
References: <24529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24529#issuecomment-290917439
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I think I understand what is happening:

```
# ls -lah /var/lib/acme/acme-challenge/
drwxr-xr-x 3 root  root  4.0K Jan 26 21:49 .
drwxr-xr-x 4 nginx nginx 4.0K Jan 26 21:49 ..
drwxr-xr-x 3 root  root  4.0K Jan 26 21:49 .well-known
```

See how `/var/lib/acme/` is owned by `nginx` but the subdir `/var/lib/acme/acme-challenge/` is owned by `root`?

Commit https://github.com/NixOS/nixpkgs/commit/75f131da02c00027b9a8240fb74d117cb0f9d9cf#diff-3ac514cd8063d3114597ce7aa42b27cfR181 added `chown 'nginx:nginx' '/var/lib/acme'` to the pre-start script, but since it doesn't use `chown -R`, it is possible that there are older existing subdirs (like `acme-challenge` from my example) that are owned to `root` from before that commit went it.

I believe that should be `chown -R`.

@domenkozar do you agree?

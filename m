From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchGit does not find private git repo
Date: Mon, 16 Jul 2018 05:38:59 +0000
Message-ID: <35383.c405153069@nixpkgs.nixlore.dev>
In-Reply-To: <35383@nixpkgs.nixlore.dev>
References: <35383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35383#issuecomment-405153069
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's the Hydra user that needs the key, since Hydra fetches the repo. 

You'll want to do this securely, since the private key could be used for nefarious purposes. That means keeping it out of the Nix store, which is world-readable (or worse, in a binary cache somewhere). To accomplish this, I wrote a bit of NixOS+NixOps config that ensures the key is uploaded to the `/run/keys` filesystem and then copied with secure permissions to the Hydra host's local (persistent) filesystem. You can see that here:

https://gist.github.com/dhess/6bbb00100b0fe9b8e17472c0c62bfb10

Note that the config shown there assumes your Hydra username is `hydra`.

Also note that, in addition to installing the private key for your repo, you'll also want to pre-seed the GitHub public host key so that `ssh` can connect without trying to prompt whether you want to accept the host public key. The config shown above does that as well, assuming you have the key plaintext stored in a file named `github.com.pub`.

(I would also suggest creating a private key explicitly for Hydra's use, so that if it is compromised or retired, it's easy to revoke and doesn't affect other users of your repo.)

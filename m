From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How can I fix a corrupt manifest.nix?
Date: Wed, 26 Feb 2020 23:55:56 +0000
Message-ID: <18279.c591704927@nixpkgs.nixlore.dev>
In-Reply-To: <18279@nixpkgs.nixlore.dev>
References: <18279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18279#issuecomment-591704927
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was helpful in diagnosing my issue:
```
# any nix-env command, including the one ran by home-manager
error: syntax error, unexpected $end, at /nix/store/ry2b0qwvhdvdlmrrkawj9c6xiy9d6krs-env-manifest.nix:1:1
```


For home-manager users, see what is populating your profile:
```
nix-store -q --references ~/.nix-profile
```
look for `home-manager-path`, mine was:
```
/nix/store/ghj6r1157710pdw113rmfg1nj46f0f7s-home-manager-path
```

To remove the broken manifest:
```
$ sudo rm -r /nix/var/nix/profiles/per-user/user/profile-*-link
```
then I could run home-manager again (using the path from earlier):
```
/nix/store/ghj6r1157710pdw113rmfg1nj46f0f7s-home-manager-path/bin/home-manager switch
```

Everything works as intended now

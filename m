From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwallet-pam: wrap pam_kwallet_init
Date: Tue, 01 Oct 2019 02:31:02 +0000
Message-ID: <70140.c536832740@nixpkgs.nixlore.dev>
In-Reply-To: <70140@nixpkgs.nixlore.dev>
References: <70140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70140#issuecomment-536832740
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, that's because it's a bash script
```
#!/nix/store/l6h4ya0wzb4b8mr0y58k2gh2nhfql4sn-bash-4.4-p23/bin/sh

if test -n "$PAM_KWALLET5_LOGIN" ; then
    env | /nix/store/abmhyn7g89695m9zaqjqg4y94a065mm7-socat-1.7.3.3/bin/socat STDIN UNIX-CONNECT:$PAM_KWALLET5_LOGIN
fi
```

From: "andymandias" <andymandias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS sshd_config and/or PAM(?) breaks this config
Date: Sat, 25 Apr 2020 07:11:57 +0000
Message-ID: <18503.c619333915@nixpkgs.nixlore.dev>
In-Reply-To: <18503@nixpkgs.nixlore.dev>
References: <18503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18503#issuecomment-619333915
X-GitHub-Login: andymandias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still running into the same issue now.  What I have had success with is setting

    challengeResponseAuthentication = false;
    passwordAuthentication = true;

then using `Match` to set `PasswordAuthentication No`.  I'm not sure how feasible this is when using `Address` to match, but it's fairly straightforward when using  `LocalPort` for matching.

From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS option defaults referring to store paths should display in manual
Date: Thu, 24 Sep 2015 18:36:12 +0000
Message-ID: <10039.c143014133@nixpkgs.nixlore.dev>
In-Reply-To: <10039@nixpkgs.nixlore.dev>
References: <10039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10039#issuecomment-143014133
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe something like:

```
  mkOption {
    default = "${pkgs.xxx}";
    default-for-manual = "\${pkgs.xxx}";
  }
```

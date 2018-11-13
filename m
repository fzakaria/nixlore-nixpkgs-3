From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libredirect: misc changes
Date: Tue, 13 Nov 2018 15:04:15 +0000
Message-ID: <50302.c438297955@nixpkgs.nixlore.dev>
In-Reply-To: <50302@nixpkgs.nixlore.dev>
References: <50302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50302#issuecomment-438297955
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig good idea about `makeWrapper`, although I am not exactly sure how to structure this. Something like:
```nix
{ libredirect, myprogram, iana-etc }:
libredirect.wrapWith {
  bin = "${myprogram}";
  redirects = {
    "/etc/protocols" = "${iana-etc}/etc/protocols";
  };
}
```
but then it's not very composable

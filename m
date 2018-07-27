From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix commands randomly giving "error: opening file '[': No such file or directory"
Date: Fri, 27 Jul 2018 07:16:03 +0000
Message-ID: <43796.c408333626@nixpkgs.nixlore.dev>
In-Reply-To: <43796@nixpkgs.nixlore.dev>
References: <43796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43796#issuecomment-408333626
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have the possbility to run your instance on a locally modified nixpkgs checkout? 

If yes: it would be helpful to include shell tracing in the activation script. This means: insert a `set -vx` in nixos/modules/system/activation/activation-script.nix around line 77 and wait for the error to occur. Then save the output and attach it to the ticket. This would help other devs to spot the error.

If no: then we have to come up with another approach. :-)

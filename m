From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhparams module: Generate Diffie-Hellman parameters
Date: Mon, 07 Dec 2015 17:38:31 +0000
Message-ID: <11505.c162602901@nixpkgs.nixlore.dev>
In-Reply-To: <11505@nixpkgs.nixlore.dev>
References: <11505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11505#issuecomment-162602901
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, okay then. I like the idea, but I think this should be a reusable
package, e.g.:

```
{
  environment.etc = pkgs.generateDHParams {
    determinedBy = [ config.networking.hostName ];
    files = {
      "nginx/dhparam.pem".type = "pem";
      "ssl/dhparam-2048.pem".type = "pem";
      "ssh/moduli".type = "moduli";
    };
  };
}
```

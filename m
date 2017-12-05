From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.stack doesn't properly have network access (when run inside Docker)
Date: Tue, 05 Dec 2017 08:06:27 +0000
Message-ID: <15168.c349226861@nixpkgs.nixlore.dev>
In-Reply-To: <15168@nixpkgs.nixlore.dev>
References: <15168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15168#issuecomment-349226861
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @puffnfresh,
the /etc/protocols tip moved me a step forward, thanks!
When adding the `--volume /etc/protocols:/etc/protocols` flag to the docker run command and running `nix-shell --pure -p "haskell.packages.ghc802.ghcWithPackages (pkgs: with pkgs; [stack])"` inside the container I get:

> [nix-shell:/]$ stack new foo
Downloading template "new-template" to create project "foo" in foo/ ...
HttpExceptionRequest Request {
  host                 = "raw.githubusercontent.com"
  port                 = 443
  secure               = True
  requestHeaders       = []
  path                 = "/commercialhaskell/stack-templates/master/new-template.hsfiles"
  queryString          = ""
  method               = "GET"
  proxy                = Nothing
  rawBody              = False
  redirectCount        = 10
  responseTimeout      = ResponseTimeoutDefault
  requestVersion       = HTTP/1.1
}
 (InternalException (HandshakeFailed (Error_Protocol ("certificate has unknown CA",True,UnknownCa))))

What else would I have to bind in the container?

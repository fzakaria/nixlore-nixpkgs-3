From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple layers docker images don't work
Date: Fri, 28 Jul 2017 12:50:04 +0000
Message-ID: <27632.c318643328@nixpkgs.nixlore.dev>
In-Reply-To: <27632@nixpkgs.nixlore.dev>
References: <27632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27632#issuecomment-318643328
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fuuzetsu I cannot reproduce your issue. I successfully built:
```
  bashOnBusybox = pkgs.dockerTools.buildImage {
    name = "bashOnBusybox";
    contents = pkgs.bashInteractive;
    fromImage = pkgs.dockerTools.pullImage {
      imageName = "busybox";
      imageTag = "latest";
      sha256 = "0dg6wlsdh4f76rin9j0shbzmlfmviv0a2m2yb06843m6y0fxni7k";
    };
  };
```
Can you provide me the base image you are using? Or could you upgrade it ? :/

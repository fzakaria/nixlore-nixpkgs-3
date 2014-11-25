From: "atanasi" <atanasi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building OpenJDK fails when using non-standard store directory
Date: Tue, 25 Nov 2014 23:54:35 +0000
Message-ID: <5127.c64493195@nixpkgs.nixlore.dev>
In-Reply-To: <5127@nixpkgs.nixlore.dev>
References: <5127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5127#issuecomment-64493195
X-GitHub-Login: atanasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to use the following config file override the bootstrap compiler with the system compiler:
{ packageOverrides = pkgs:
  {openjdk = (pkgs.callPackage <nixpkgs/pkgs/development/compilers/openjdk> {
    jdk = pkgs.runCommand "openjdk-bootstrap" {} ''
     mkdir -p $out/bin
     ln -s /usr/bin/{idlj,jar,java,javac,javah,javap,rmic} $out/bin
     ln -s /usr/lib/jvm/java-1.7.0-openjdk-amd64/{lib,include,jre} $out
'';
    }) // { outputs = [ "out" ]; };};
}
However, the build still failed with an obscure incompatibility.

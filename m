From: "barakber" <barakber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AWS CLI version 2
Date: Sun, 08 Mar 2020 09:41:03 +0000
Message-ID: <80956.c596185548@nixpkgs.nixlore.dev>
In-Reply-To: <80956@nixpkgs.nixlore.dev>
References: <80956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80956#issuecomment-596185548
X-GitHub-Login: barakber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ATM I'm using something like this if it helps:
~~~ nix
let
  pkgs = import <nixpkgs> {};
  awscli = with pkgs; stdenv.mkDerivation {
    name = "awscli";
    src = fetchzip {
      url = https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip;
      sha256 = "1pqvqhxbikqnji7nazvaqnk2czlmr3kvs1zyl13w96ym4if3np1v";
    };
    propagatedBuildInputs = with pkgs; [
    ];
    installPhase = ''
      mkdir -p $out/bin
      ./install -i $out -b $out/bin
    '';
};
in pkgs.buildFHSUserEnv {
  name = "awscli";
  targetPkgs = pkgs: with pkgs; [
    awscli
    groff
  ];
  profile = ''
    export C_INCLUDE_PATH=/usr/include:$C_INCLUDE_PATH
    export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:${awscli}/v2/dist
  '';
}
~~~

Then
~~~ shell
11:39 barak@berkos:/tmp/awscli $ nix-build
/nix/store/8kmna6m3d46n74ffd2lfq5808sw49c5j-awscli
11:39 barak@berkos:/tmp/awscli $ ./result/bin/awscli
awscli-chrootenv:barak@berkos:/tmp/awscli$
awscli-chrootenv:barak@berkos:/tmp/awscli$ aws cloudformation help
...
~~~

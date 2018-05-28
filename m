From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meta issue about kernel features dependencies
Date: Mon, 28 May 2018 09:47:36 +0000
Message-ID: <41103.c392478224@nixpkgs.nixlore.dev>
In-Reply-To: <41103@nixpkgs.nixlore.dev>
References: <41103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41103#issuecomment-392478224
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've started playing with the idea and it makes things easier but the kernel configuration system in nix is too brittle to use this to build the kernel config automatically,
```
  kernelExtraConfig = ''
          # ideally we should just have to switch OPENVSWITCH on and let nix enable the dependencies
          OPENVSWITCH y

         # but I do it manually & imperfectly.
          NF_INET y
          NF_CONNTRACK y

          NF_NAT y
          NF_NAT_IPV4 y
  '';
```
I wanted to do nixos/modules/virtualisation/openvswitch.nix
```
    boot.kernelPatches = [ {
        name = "openvswitch";
        patch = null;
        extraConfig = pkgs.openvswitch.kernelExtraConfig;
        } ];
```
but that caused some problems so I still manually specify the kernel config, just a bit better via
`mykernel = super.linux_latest.override { extraConfig=pkgs.openvswitch.kernelExtraConfig; }`.

With the current system we might have several contradicting values for CONFIG_OPENVSWITCH, it seems like the current generate-config.pl will just use the last value. It may be good to display a warning if `$requiredAnswers{$1}` is already defined in `$requiredAnswers{$1} = !(defined $2);` :
```
open ANSWERS, "<$ENV{KERNEL_CONFIG}" or die "Could not open answer file";
while (<ANSWERS>) {
    chomp;
    s/#.*//;
    if (/^\s*([A-Za-z0-9_]+)(\?)?\s+(\S+)\s*$/) {
        $answers{$1} = $3;
        $requiredAnswers{$1} = !(defined $2);
    } elsif (!/^\s*$/) {
        die "invalid config line: $_";
    }
}
close ANSWERS;
```
Also I alternate between building builtin modules (to use with qemu -kernel <myBzImage>, this way I don't have to build the initramfs) and typical kernels. But the current system seems to
```
my $answer = "";
# Build everything as a module if possible.
$answer = "m" if $autoModules && $alts =~ /\/m/ && !($preferBuiltin && $alts =~ /Y/);
# `OPENVSWITCH m` in extraConfig will override the $preferBuiltin
$answer = $answers{$name} if defined $answers{$name};
```
so one should write in extraConfig sthg akin to "OPENVSWITCH ${if preferBuiltin then "y" else "m"}", there is an opportunity for an alias there.

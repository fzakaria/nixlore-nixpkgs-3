From: "gspia" <gspia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshd does not start when listenAddresses is set to an bridge interface
Date: Fri, 18 Aug 2017 11:59:59 +0000
Message-ID: <4748.c323335121@nixpkgs.nixlore.dev>
In-Reply-To: <4748@nixpkgs.nixlore.dev>
References: <4748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4748#issuecomment-323335121
X-GitHub-Login: gspia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this same problem as #4748 but without listenAddresses in configuration.nix sshd status is ok and with listenAddresses with the proposed systemd-setting above nor without is it not working (on 17.03):

 > systemctl status sshd

The message:

>   ● sshd.service - SSH Daemon
>        Loaded: loaded (/nix/store/23ww1a7j0g98ym1896y4drcfn63gdynd-unit-sshd.service/sshd.service; enabled; vendor preset: enabled)
>        Active: failed (Result: exit-code) since Fri 2017-08-18 14:49:40 EEST; 1s ago
>       Process: 6677 ExecStart=/nix/store/vmisgqfbqywgsw9php70bbx90czr398i-openssh-7.4p1/bin/sshd -f /nix/store/lngl452hr12niq1gzjgjkgmi0c19xmdr-sshd_config (code=exited, status=255)
>      Process: 6673 ExecStartPre=/nix/store/39j4ry5wr9ppy0bi4x48qlr75v5vc6fz-unit-script/bin/sshd-pre-start (code=exited, status=0/SUCCESS)
>      Main PID: 6677 (code=exited, status=255)
 
and after that it says that "unit entered failed state" & "failed to start SSH daemon".

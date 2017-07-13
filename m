From: "eternaleye" <eternaleye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: K3b doesn't work
Date: Thu, 13 Jul 2017 00:56:49 +0000
Message-ID: <19154.c314939030@nixpkgs.nixlore.dev>
In-Reply-To: <19154@nixpkgs.nixlore.dev>
References: <19154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19154#issuecomment-314939030
X-GitHub-Login: eternaleye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just helped someone work around this; stracing k3b gave the cdrecord command it was running, and invoking that manually produced this:

```
cdrecord: Operation not permitted. rezero unit: scsi sendcmd: fatal error
CDB:  01 00 00 00 00 00
cdrecord: Operation not permitted. Cannot send SCSI cmd via ioctl.
cdrecord: Operation not permitted. Cannot open or use SCSI driver.
cdrecord: For possible targets try 'cdrecord -scanbus'. Make sure you are root.
cdrecord: For possible transport specifiers try 'cdrecord dev=help'.
```

Running the command as root _did_ work; reading `man 7 capabilities` implies that `CAP_SYS_ADMIN` grants certain privileged block-device ioctls.

My personal suggestion would be to add a `CAP_SYS_ADMIN` file capability to the `cdrecord` binary, and make it executable only by the `cdrom` group.

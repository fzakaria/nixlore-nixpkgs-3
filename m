From: "mschuwalow" <mschuwalow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cheat-engine: init at 7.7.3.1
Date: Sat, 19 Dec 2026 12:24:50 +0000
Message-ID: <560244.c7866995422@nixpkgs.nixlore.dev>
In-Reply-To: <560244@nixpkgs.nixlore.dev>
References: <560244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560244#issuecomment-7866995422
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@keenanweaver update with your proposed changes.
Without libgl in the library path, startup fails with
```
disassemblerarm64
DisassemblerThumb init
arm disassembler
[FORMS.PP] ExceptionOccurred
  Sender=Exception
  Exception=Could not load OpenGL from libGL.so.1
  Stack trace:
  $0000000000EBE108
Exception at 0000000000EBE108: Exception:
Could not load OpenGL from libGL.so.1.
```
so I left that one in.

Also checked one more time for errors logs and added pipewire and kdialog to the wrapper.

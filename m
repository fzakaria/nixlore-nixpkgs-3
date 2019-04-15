From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brillo: init at 1.4.8
Date: Mon, 15 Apr 2019 11:26:25 +0000
Message-ID: <58173.c483213579@nixpkgs.nixlore.dev>
In-Reply-To: <58173@nixpkgs.nixlore.dev>
References: <58173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58173#issuecomment-483213579
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexarice I made a mistake and it turns out running `pkexec brillo -A 0.5` does work. If I run the command unprivileged (though my user has been added to the video group, logged out and back in), the command does not work and gives the following error:
```
brillo -A 0.5 -v 1
!ERR: src/file.c:191    file_read():    fopen: No such file or directory: '/home/andersea/.cache/brillo/backlight.intel_backlight.mincap'
!ERR: src/file.c:161    file_open():    open: Permission denied: '/sys/class/backlight/intel_backlight/brightness'
!ERR: src/main.c:24     main(): Execution failed
```

From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar: init at 0.4.0
Date: Tue, 05 Mar 2019 09:12:44 +0000
Message-ID: <54627.c469601025@nixpkgs.nixlore.dev>
In-Reply-To: <54627@nixpkgs.nixlore.dev>
References: <54627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54627#issuecomment-469601025
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In do not want to make ```waybar``` sway-only as it is not by design. That is why I made it depend on the ```graphical-session.target``` instead, which should be the correct and general way (see e.g. #22671).

@primeos Thank you for your feedback. As ```SWAYSOCK``` is needed inside a sway session for the IPC message client to function anyway, any systemd solution will have to take care of this as well. If I find some time to clean up my solution, I will make sure to open a pull request and let you know.

Hardcoding ```SWAYSOCK``` is not sensible solution as the name always contains the process id of sway (i.e. ```/run/user/1000/sway-ipc.1000.1547.sock```).

@alyssais I have no plans to change this further, thank you for your help to get this merged.

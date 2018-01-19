From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: su does not retain `XDG_RUNTIME_DIR`
Date: Fri, 19 Jan 2018 18:12:23 +0000
Message-ID: <34042.c359046156@nixpkgs.nixlore.dev>
In-Reply-To: <34042@nixpkgs.nixlore.dev>
References: <34042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34042#issuecomment-359046156
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running (modern) graphical applications as a different user never worked well – there were some issues with `ICE_Authority` and other files changing ownership breaking the user session. Polkit actually solves this issue, but you need to create a policy file (see https://unix.stackexchange.com/questions/203136/how-do-i-run-gui-applications-as-root-by-using-pkexec/203149). 

As I understand it, [`systemsettings5`](https://userbase.kde.org/File:Systemsettings-plasma5_4.png) is KDE’s variant of Control Center. Why would you want to run that as root?

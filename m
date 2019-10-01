From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightlocker: broken on second lock activation with systemd 243
Date: Tue, 01 Oct 2019 12:46:38 +0000
Message-ID: <69399.c537019718@nixpkgs.nixlore.dev>
In-Reply-To: <69399@nixpkgs.nixlore.dev>
References: <69399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69399#issuecomment-537019718
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just upgraded light-locker to the latest commit: https://github.com/the-cavalry/light-locker/commit/7587b53954a4d1c41a76d178d5e11ebb59eba922 but now there is a delay after suspend where my session is unlocked before light-locker actually locks the screen. Maybe this is because they dropped upower events: https://github.com/the-cavalry/light-locker/commit/7587b53954a4d1c41a76d178d5e11ebb59eba922#diff-c82195dae9a98fbd24be9f5bdd693739L1383

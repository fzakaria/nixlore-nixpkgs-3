From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amberol: background playback fails
Date: Sat, 26 Dec 2026 13:07:48 +0000
Message-ID: <607132.c8093782738@nixpkgs.nixlore.dev>
In-Reply-To: <607132@nixpkgs.nixlore.dev>
References: <607132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607132#issuecomment-8093782738
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Speculation, I haven't looked much into this) IIRC there were some issues with the `cgroup` of applications. This could be related to NixOS doing some funky stuff with the `cgroup`. I just tested the flatpak version against the one we ship in nixpkgs. Background play with the Flatpak version (on the top) works perfectly fine but doesn't work with the one we ship (it uses the cgroup from the terminal since it was launched there).

https://github.com/user-attachments/assets/24340f00-5308-4643-a8e4-e9271468ce46

But even when launching it as an app, it still fails.

https://github.com/user-attachments/assets/9d79ce84-61d4-462e-87ac-a49feca8a8ed

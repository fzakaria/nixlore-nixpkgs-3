From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android emulator crashes when launched from Android Studio FHS environment
Date: Wed, 09 Oct 2019 23:05:43 +0000
Message-ID: <70844.c540243423@nixpkgs.nixlore.dev>
In-Reply-To: <70844@nixpkgs.nixlore.dev>
References: <70844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70844#issuecomment-540243423
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alapshin thank you very much for the detailed bug report, that's very useful :)

@alexbakker created a PR that should address this issue: #70857
But unfortunately I didn't have time to test it yet (I don't use Android-Studio anymore and did only test the builds on my Desktop-PC where the Emulator doesn't run (IIRC due to the AMD CPU, possibly also due to the incompatible GPU)).

Comparing your patch with #70857 I've noticed that you've added some additional dependencies:
- dbus
- libxcb

Maybe we should add those in #70857 as well.

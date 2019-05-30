From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengl: provide swrast as fallback when no GL drivers are found
Date: Thu, 30 May 2019 08:11:21 +0000
Message-ID: <62177.c497245499@nixpkgs.nixlore.dev>
In-Reply-To: <62177@nixpkgs.nixlore.dev>
References: <62177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62177#issuecomment-497245499
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like a fallback in principle but we need to address the problem of people misunderstanding how their software works. Specifically: someone starts a graphics-heavy application from Nix on a non-NixOS system. It starts but is slow for some reason. As I feel people don't expect that to happen because wrong drivers were chosen; instead they think it's a problem with their current drivers or their video card is slow or something and will lose time debugging.

This can be solved if a debug message of some sort is displayed (e.g. "Falling back to software rendering; if you are on non-NixOS you need nixGL to run applications with hardware rendering."); maybe a patch to `libglvnd`?

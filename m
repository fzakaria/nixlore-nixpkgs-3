From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [16.09] wayland: revert global version back to 1.9 [-> staging]
Date: Sun, 02 Oct 2016 18:29:34 +0000
Message-ID: <19168.c250986763@nixpkgs.nixlore.dev>
In-Reply-To: <19168@nixpkgs.nixlore.dev>
References: <19168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19168#issuecomment-250986763
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it needs wayland > 1.9, shouldn't it break at runtime if mesa is linked against wayland 1.9?

Only the _drivers_ are linked against Wayland 1.9. Nothing depends on them explicitly, but when there is a version mismatch, bad things (may) happen.

I think the simplest solution here is to provide a separate `mesa_drivers` for non-NixOS users linked against Wayland 1.9. Some things will be broken, but (evidently?) less than using Wayland 1.12. NixOS needs to stay on Wayland 1.12.

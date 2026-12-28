From: "steve0-t" <steve0-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helium-bin: init at 0.23.4.1
Date: Mon, 28 Dec 2026 15:22:45 +0000
Message-ID: <605069.c8155025508@nixpkgs.nixlore.dev>
In-Reply-To: <605069@nixpkgs.nixlore.dev>
References: <605069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605069#issuecomment-8155025508
X-GitHub-Login: steve0-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ippyaku here you go, its not that extensive though.

**Table 1 - Observations**
| Graphics driver | WebGL | WebGL2 | Rendering |
|---|---|---|---|
| Freedreno (OpenGL ES) | ok | ok | ok |
| Turnip (Vulkan) | ok | ok | ok but see T.2 |
| Zink (OpenGL over Vulkan) | ok | ok | ok |

**Table 2 - Performance observations**
| Graphics backend | Sustained FPS at 30k fish |
|---|---:|
| Freedreno (OpenGL ES) | ~120 |
| Zink (OpenGL over Vulkan) | ~120 |
| Turnip (Vulkan via ANGLE) | ~60 |

Results are from testing [webglsamples.org/aquarium](https://webglsamples.org/aquarium/aquarium.html)
Frame rates scaled with the number of fish, suggesting a
workload-dependent performance difference rather than a fixed
frame rate limitation.

However, this is not really packaging related.

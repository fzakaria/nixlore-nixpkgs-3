From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.1
Date: Sun, 29 Nov 2026 14:32:41 +0000
Message-ID: <584562.c7257385572@nixpkgs.nixlore.dev>
In-Reply-To: <584562@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562#issuecomment-7257385572
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129143241.heucy-eNza9YaF7SmmXoUPwYt_5CgBq3WgsYqogFpys@z>

@mandeepsan Thanks for testing. Could you try the spinning cube at https://get.webgl.org/ in the graphical GNOME session using the same cached build?

 ```sh
 LADYBIRD_SANDBOX_DEBUG=1 nixGLIntel /path/to/Ladybird \
   --temporary-profile https://get.webgl.org/
```

If it still fails, could you share any `Sandbox refusal` lines from the `Compositor` around the EGL error? That would help identify which nixGL driver paths are still blocked.

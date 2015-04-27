From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender's GPU support
Date: Mon, 27 Apr 2015 10:36:01 +0000
Message-ID: <7582.c96602409@nixpkgs.nixlore.dev>
In-Reply-To: <7582@nixpkgs.nixlore.dev>
References: <7582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7582#issuecomment-96602409
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, your script might need

```
bpy.context.user_preferences.system.compute_device = 'CUDA_0'
bpy.context.user_preferences.system.compute_device_type = 'CUDA'
bpy.context.scene.cycles.device = 'GPU'
```

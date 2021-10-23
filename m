From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Sat, 23 Oct 2021 17:13:36 +0000
Message-ID: <9415.c950183227@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-950183227
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @timjrd!

I am trying to make an `AppImage` for an application that uses OpenGL via Qt/QML. I have tried to adapt your hack:
- Reapplied your changes to `AppRun.c` in `nix-bundle` here: https://github.com/arximboldi/nix-bundle/
- Extracted out and adapted the wrapper generation: https://gist.github.com/arximboldi/31848bcadfc27f98ddc6df78558aaed5

The wrapper seems to be used correctly, however it still fails when running on a Ubuntu installation (VirtualBox):

![Screenshot from 2021-10-23 19-12-01](https://user-images.githubusercontent.com/4521138/138565585-fa3e36b3-a37f-481c-b9f0-2d5dd8c6bc45.png)

Do you have some idea of what's going on? It feels like maybe the app is not trying to use the OpenGL driver in the `LD_LIBRARY_PATH`?

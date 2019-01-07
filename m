From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia 390: primusrun broken on 18.09 stable X BadMatch X_GLXSwapBuffers
Date: Mon, 07 Jan 2019 23:52:03 +0000
Message-ID: <48795.c452124416@nixpkgs.nixlore.dev>
In-Reply-To: <48795@nixpkgs.nixlore.dev>
References: <48795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48795#issuecomment-452124416
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can fix this issue by exporting `__GLVND_DISALLOW_PATCHING=1`, for example:

```nix
{
  environment.variables = {
    # Workaround Bumblebee issue.
    # https://github.com/Bumblebee-Project/Bumblebee/issues/971#issuecomment-410386426
    __GLVND_DISALLOW_PATCHING = "1";
  };
}
```

Maybe Bumblebee's `default.nix` itself should export this variable?

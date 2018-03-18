From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam_u2f: also require first factor?
Date: Sun, 18 Mar 2018 09:21:32 +0000
Message-ID: <29172.c373983649@nixpkgs.nixlore.dev>
In-Reply-To: <29172@nixpkgs.nixlore.dev>
References: <29172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29172#issuecomment-373983649
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've written a module to override the default behavior:
https://gist.github.com/vlaci/80bebce47a8ac6770035d362b3d004e0

I've used to hardcode PAM configuration to overcome this limitation but it was really brittle because every time the list of installed services changed I had to remember to look into the generated service file and copy-paste the modified version back to `configuration.nix`.

The module works via extending the default PAM service configuration with a hook which replaces the default rule corresponding to `pam_u2f.so` in the service's `text` attribute. This way the configuration remain customizable via the `security.pam` module.

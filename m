From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: Always include /run/opengl-driver(-32)/share in search path.
Date: Fri, 28 Jun 2019 23:31:48 +0000
Message-ID: <62869.c506905130@nixpkgs.nixlore.dev>
In-Reply-To: <62869@nixpkgs.nixlore.dev>
References: <62869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62869#issuecomment-506905130
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure I have full context, but it looks like this is part of a larger effort to allow things linked against vulkan-loader to Just Work without depending on the environment? That seems reasonable and I don't see any issues (and I'm glad to see upstreaming in progress!), it was just a surprise.

We don't really have a way to make things Just Work on non-NixOS, this was mostly to simplifying the configuration and bring it in line with how it works for other GPU-based APIs (OpenGL, opencl, vdpau) - to always look in `/run/opengl-driver` without needing environment variables. In this case it was actually really strange because the vulkan-loader was configured to look there only as a fallback if `XDG_DATA_DIRS` was unset, so despite having that path hardcoded, it still needed that path in `XDG_DATA_DIRS` in the end.

From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make docker-containers restart policy configurable
Date: Mon, 03 Feb 2020 11:20:19 +0000
Message-ID: <76479.c581364657@nixpkgs.nixlore.dev>
In-Reply-To: <76479@nixpkgs.nixlore.dev>
References: <76479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76479#issuecomment-581364657
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That approach is quite a drastic change as it makes the container run as a daemon managed by dockerd instead of a service managed by systemd.  
This will make docker-containers behave slightly differently but might be the better choice when all the kinks are worked out (especially for restart policies).

My approach is more conservative as it only enhances the current functionality without changing the default behavior at all.

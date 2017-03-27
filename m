From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix store path copying in Google Compute Engine image build
Date: Mon, 27 Mar 2017 09:02:30 +0000
Message-ID: <24264.c289394850@nixpkgs.nixlore.dev>
In-Reply-To: <24264@nixpkgs.nixlore.dev>
References: <24264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24264#issuecomment-289394850
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@8573: I'd also suspect that rsync just works around the 9p corruption bug. When applying the 9p client fixes, cp doesn't complain anymore, so that's proof enough for me that there are on actual hard-links.

I am not sure on whether I'd keep rsync over cp. Eventually it doesn't matter that much. What I hoped to do was to unify all the image building scripts for GCE/Azure/AWS as they all look very similar to each other. But that's the matter of a different PR.

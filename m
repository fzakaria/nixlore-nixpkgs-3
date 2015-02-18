From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Okular's PDF rendering is awful
Date: Wed, 18 Feb 2015 17:54:19 +0000
Message-ID: <6366.c74912357@nixpkgs.nixlore.dev>
In-Reply-To: <6366@nixpkgs.nixlore.dev>
References: <6366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6366#issuecomment-74912357
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also just checked if including `poppler_data` would help, with no success. I don't really know why it would. By the way, recent versions of Poppler can detect the data package at runtime, so we should probably start including it by default as a `buildInput`. The way it's built now, one must set an environment variable that isn't even set by default on NixOS. The data package is small, and this would help users with unusual encodings.

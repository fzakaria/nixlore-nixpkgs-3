From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make gcc5 a nativeBuildInput for OpenCV.
Date: Sat, 29 Jul 2017 17:54:30 +0000
Message-ID: <27694.c318847372@nixpkgs.nixlore.dev>
In-Reply-To: <27694@nixpkgs.nixlore.dev>
References: <27694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27694#issuecomment-318847372
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will most probably not change anything as @joachifm and @dezgeg have tried to explain, probably the resulting executable has a reference to gcc itself. That might possibly be needed, possibly only in a string. You might want to look at `removeReferencesTo` for that. I would oppose merging this, unless you can show us dependency graphs that show that this really changes the runtime dependencies.

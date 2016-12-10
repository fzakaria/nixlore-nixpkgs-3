From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endless sky: init at 0.9.4
Date: Sat, 10 Dec 2016 12:10:05 +0000
Message-ID: <21010.c266203564@nixpkgs.nixlore.dev>
In-Reply-To: <21010@nixpkgs.nixlore.dev>
References: <21010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21010#issuecomment-266203564
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the package builds under OSX then I think it is good practice to include it. You'll need a `platforms` field inside `meta`, though. Something like `platforms = platforms.mesaPlatforms` should be fine if OSX should be included (I assume Endless Sky uses Mesa).

Edit: Actually I'm uncertain how mesaPlatforms should be used. Only when mesa is an explicit dependency or when the package uses OpenGL? Maybe platforms.all would be fine here?

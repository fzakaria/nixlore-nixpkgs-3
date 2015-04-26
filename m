From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Find a better pattern for using Nixpkgs config
Date: Sun, 26 Apr 2015 17:54:44 +0000
Message-ID: <7446.c96413810@nixpkgs.nixlore.dev>
In-Reply-To: <7446@nixpkgs.nixlore.dev>
References: <7446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7446#issuecomment-96413810
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Phreedom You wouldn't need a tri-state for the case of a solid qt gui and experimental gtk gui. If a user has both gtk & qt support enabled it would pick the qt gui unless they did a forceful override of the package. In the case where they want gtk only, it might even be nice if packagers added warnings about certain features being experimental / scary. Then the end user would get the idea that maybe they should enable qt or they can stick with experimental.

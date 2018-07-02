From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5: could not find the qt platform plugin "cocoa" in ""
Date: Mon, 02 Jul 2018 23:56:30 +0000
Message-ID: <42893.c401971886@nixpkgs.nixlore.dev>
In-Reply-To: <42893@nixpkgs.nixlore.dev>
References: <42893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42893#issuecomment-401971886
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is true, and this should definitely be possible to achieve at least when `qtbase` plugins are sufficient for the application. The only difficulty with implementing this that I know is that Qt loads all plugins that it can find, but it should only be allowed to find compatible plugins (built against the same revision of qtbase), and it probably shouldn't load the same plugin twice (when it appears in multiple search paths).

Nixpkgs support Qt plugins thanks to https://github.com/ttuegel/qtbase/commit/efad4548aeeb7218600ca2188307bd9668c93d7c. May @ttuegel have had an alternative idea when he reverted it in https://github.com/ttuegel/qtbase/commit/20ab8e8d4bde38e83e9b50c6b457e4a517975417?

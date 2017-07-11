From: "calvertvl" <calvertvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: fix html5lib error
Date: Tue, 11 Jul 2017 14:47:29 +0000
Message-ID: <27290.c314468336@nixpkgs.nixlore.dev>
In-Reply-To: <27290@nixpkgs.nixlore.dev>
References: <27290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27290#issuecomment-314468336
X-GitHub-Login: calvertvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh, I'm not sure where else, but the command in question is `calibredb`; there is a way to pass it a URL, so as long as you have calibre running with the server enabled (or run the standalone server), then this one will show all book titles in the library matching the search (in this case, any works by Arthur Conan Doyle is used as the exemplar).
```
calibredb \
    --with-library="http://localhost:8080/#Calibre_Library" \
    list \
    -f title \
    -sort_by=title \
    -s 'authors:"=Arthur Conan Doyle"'
```
This does assume that your library uses the default name of `Calibre Library`; there are instructions for how to use `calibredb` to get a list of libraries on the server which IIRC should also trigger the bug.

I discovered yesterday that my computer's case fans are dead, so it overheats if I do any long compilation, so e.g. building chromium causes it to lock up or power off. As such, I hadn't gotten this into actual use to see if this is an issue in practice; I was just able to verify that the base commands would handle `<cmd> --help` as they have in the past. I'll run the above test once I have the system fully working, and will see if I can figure out another way around this, but we may have to override mechanize just for calibre (to not propagate html5lib).

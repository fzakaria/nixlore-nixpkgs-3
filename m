From: "jcrben" <jcrben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QT version mismatch error
Date: Sun, 01 Apr 2018 20:18:40 +0000
Message-ID: <37864.c377813751@nixpkgs.nixlore.dev>
In-Reply-To: <37864@nixpkgs.nixlore.dev>
References: <37864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37864#issuecomment-377813751
X-GitHub-Login: jcrben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perusing this real quick (haven't hit it yet) - the discussion at https://github.com/NixOS/nixpkgs/issues/17448#issuecomment-246200371 suggests this was believed to be fixed and just a side effect of leftovers from older installations? Seems like that isn't true.

>  The actual problem is with Qt's numerous plugins: these are (or can be) loaded from the system path. This would not be a problem if Qt had any notion of plugin versions, but it does not: Qt just loads whatever plugins it thinks it needs and segfaults be damned.
* from https://github.com/NixOS/nixpkgs/issues/15498#issuecomment-220389179
    * the fix was https://github.com/NixOS/nixpkgs/commit/d19dc420d250fd115693724af543a3082175b5c0

May be worthwhile to file something upstream to at least nudge Qt/KDE in the right direction if there's something to make it easier? I've been getting a bit involved with KDE and will keep this in mind...

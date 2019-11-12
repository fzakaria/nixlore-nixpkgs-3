From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grip-0.8: indexed grip
Date: Tue, 12 Nov 2019 22:13:58 +0000
Message-ID: <60182.c553141311@nixpkgs.nixlore.dev>
In-Reply-To: <60182@nixpkgs.nixlore.dev>
References: <60182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60182#issuecomment-553141311
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I tested it on Windows. Crosscompiled on NixOS targeted Windows and run in Wine and native Windows10.

On November 12, 2019 10:26:50 PM GMT+01:00, Daniel Schaefer <notifications@github.com> wrote:
>JohnAZoidberg commented on this pull request.
>
>
>
>> +    sha256 = "0bkqarylgzhis6fpj48qbifcd6a26cgnq8784hgnm707rq9kb0rx";
>+  };
>+
>+  nativeBuildInputs = [ pkgconfig cmake ];
>+
>+  buildInputs = [ boost ];
>+
>+  patchPhase = ''
>+    sed -i -e 's/"CUSTOM-BUILD"/${version}/' src/general/config.h
>+  '';
>+
>+  meta = with stdenv.lib; {
>+    description = "Fast, indexed regexp search over large file trees";
>+    homepage = "https://github.com/sc0ty/grip";
>+    license = licenses.gpl3;
>+    platforms = platforms.linux ++ platforms.windows;
>
>You tested it on Windows?
>I think we shouldn't exclude MacOS	because it is very likely to work.
>We can exclude it, once somebody notices it doesn't work there.
>
>--
>You are receiving this because you authored the thread.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/60182#discussion_r345453490

--
Sent from my Android device with K-9 Mail. Please excuse my brevity.

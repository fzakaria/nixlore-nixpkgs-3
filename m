From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: repackage in an FHS environment
Date: Thu, 14 Jul 2016 09:20:45 +0000
Message-ID: <16752.c232612581@nixpkgs.nixlore.dev>
In-Reply-To: <16752@nixpkgs.nixlore.dev>
References: <16752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16752#issuecomment-232612581
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Keeping LD_LIBRARY_PATH is fine by me. (I didn't see the missing ":" after "--set LD_LIBRARY_PATH", so I assumed that method was broken and we _needed_ targetPkgs.)
- If nobody says the existing android-studio with $ANDROID_HOME pointing to read-only Nix store works for them, then yes, we should remove (replace) it. But I don't think we should change the attrpath: keep using idea.android-studio.
- I think the openjdk -> oraclejdk change deserves its own commit. From what I can tell, it is related to a font rendering issue on non-NixOS. When searching the web, I saw several people claiming android-studio works fine with openjdk. (My own testing indicates so too.) Using openjdk on non-NixOS might have font rendering issues in all apps, and fixing it only for android-studio is, well, unsatisfactory (in the long run).

(Part of) your commit message says:

```
Because some Android build tools are shipped as 32-bit binaries, this
package is wrapped in an FHS environment to provide development headers
needed for both architectures.
```

To me, that doesn't explain why we need and FHS environment. We can package 32-bit apps on 64-bit systems just fine without FHS. IMHO, the problem is that android-studio downloads prebuilt binaries for the host system, as part of the Android SDK. And these tools (e.g. "mksdcard") have a "/lib/ld-linux.so.2" interpreter (won't work on NixOS). Or, at least, that is _one_ blocking issue that I know of.

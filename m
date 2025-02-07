From: "kjkent" <kjkent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: General problems with environment variable wrappers
Date: Fri, 07 Feb 2025 01:54:53 +0000
Message-ID: <60260.c2641741951@nixpkgs.nixlore.dev>
In-Reply-To: <60260@nixpkgs.nixlore.dev>
References: <60260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60260#issuecomment-2641741951
X-GitHub-Login: kjkent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Environment variables are propagated to child processes. I believe this is the most problematic thing.

This may be relied upon for more complex programs where the environment variable is needed for parent and child process. e.g. overriding a variable for Wayland compatibility. `QT_QPA_PLATFORM=wayland` is often set, but for `android-studio` this needs to be unset or changed to `xcb`. The device emulator runs as a child process and, if it has the same constraints as the main process, would need the variable change propogated.

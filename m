From: "Waelwindows" <Waelwindows@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building a react-native Android project fails (gradle)
Date: Wed, 09 Aug 2023 21:36:46 +0000
Message-ID: <72220.c1672185738@nixpkgs.nixlore.dev>
In-Reply-To: <72220@nixpkgs.nixlore.dev>
References: <72220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72220#issuecomment-1672185738
X-GitHub-Login: Waelwindows
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can also try this in your project `gradle.properties`: `systemProp.org.gradle.project.android.aapt2FromMavenOverride=...`

This is not really portable and it risks contaminating repo if you forget to remove it.

IMHO i think aliasing the gradle command inside of a shell hook is the best solution out of the above since it avoids polluting the filesystem and is transient.

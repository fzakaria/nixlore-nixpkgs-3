From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-android
Date: Sat, 09 Jan 2016 21:41:19 +0000
Message-ID: <9973.c170284772@nixpkgs.nixlore.dev>
In-Reply-To: <9973@nixpkgs.nixlore.dev>
References: <9973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9973#issuecomment-170284772
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@geraldus Hi. Happy new year! I am currently developing android app using Haskell (not entirely Haskell, using both Java and Haskell). So yes, it's possible to make GUI program. How to do that is a matter of calling Java function and passing data structure through Java Native Interface. It involves a significant writing of some infrastructure. There are some hiccups due to the peculiarity of Android system (especially stack frame related to a thread), so I had to make a bridge runtime (written in C++) for smoothing some bad behavior when communicating and also improved haskell protocol buffer library to support sum types. 

As for Android Studio, I do not think that it is impossible in principle, but I guess there are lots of difficulties. I am just working with emacs and CLI only. But my build system on Java side is to use Gradle, so it should be compatible with the current version of Android Studio. BTW, I am rather anti-IDE (this is purely personal preference. I am optimizing myself to all command line mode tools except web browser. :-) )  so on my side, I would not pursue for that direction much.

p.s. If you try to make android game thing, then there's completely different path by using NativeActivity. In this approach, Java is not needed at all, but then all the GUI components must be provided from developer side. [Keera Studio](http://keera.co.uk/blog/) is one of the state-of-the-arts leader for Android game making. They use SDL for GUI AFAIK.

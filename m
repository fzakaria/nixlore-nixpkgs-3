From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] javacard-devkit: init at 2.2.2
Date: Tue, 31 Jul 2018 01:04:38 +0000
Message-ID: <44148.c409060205@nixpkgs.nixlore.dev>
In-Reply-To: <44148@nixpkgs.nixlore.dev>
References: <44148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44148#issuecomment-409060205
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your help, @aszlig!

So I think the last remaining question is how to handle the differences of `javac` between `javacard-devkit` and `oraclejdk*` / `jdk*`.

Basically, the differences between the two are that `javacard-devkit` needs for successful compilation:
 1. Additions to the `CLASSPATH` that point into the store (in order to find the required dependencies)
 2. Additional arguments, for instance `-source 1.5 -target 1.5` to specify the Java version (it can go at least from `1.2` to `1.5`, `converter` doesn't support anything more recent but I haven't tried anything older)

What I'm thinking is, reasonably we can't leave it up to the user to do 1, because that points into the store and would be a PITA. So this must be done by the `javacard-devkit` derivation.

For 2… it's more complex: maybe someone wants to compile an older Java Card applet that was designed for use with `1.2`? Yet at the same time it's most likely to be unnecessary boilerplate and a cause for head-scratching from someone who wouldn't know these arguments are required. So the question looks like it's a bit “How far do we want to go from upstream for our users' sake?”. I'd lean towards leaving these arguments outside of `javacard-devkit`, mostly for the ancient-addon use case.

Now, *if* the idea is to keep only 1 included in `javacard-devkit`, remains the question of how to do this.  I see again two options:
 1. Have a wrapped `javac` in the `javacard-devkit` derivation
 2. Have a `javacardc` in the `javacard-devkit` derivation, that wraps `oraclejdk`'s `javac`.

I can see advantages and disadvantages for both options:
 1. *Pros*: Closer to upstream recommended building system. Consistent to most documentation that could be found online.
    *Cons*: Might cause conflicts if installed globally at the same time as `oraclejdk` or `jdk`. (but is this actually an issue? anyway adding something to the `CLASSPATH` should hopefully not break anything, so it'd be a matter of making sure that `javacard-devkit`'s `javac` overrides `oraclejdk`'s or `jdk`'s)
 2. *Pros*: No conflict. Appears to [be the name of the Java Card 3 tool](https://people.dsv.su.se/~jary4935/abtpd/UserGuide_html/tool-commands-connected.html) (not sure whether this is actually a bonus or a malus, given JC3 has no linux version…)
    *Cons*: Farther from the (few) docs that can be found online. Requires specific documentation and especially requires that the user actually reads said documentation.

A coin throw told me option 2 was better, but that's only a coin throw's opinion.

What do you think about this? :)

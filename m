From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/28] [WIP] Nix Java/Maven environment
Date: Tue, 02 Feb 2016 15:15:44 +0000
Message-ID: <12770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12770
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**DO NOT MERGE**

I am looking for feedback here before I continue.
My laptop is for RMA, so I figured I use the time to gather feedback.

This is intended to provide a full Java/Maven environment for NixOS.
Maven is a giant mess of circular dependencies and odd behaviour :)

What I am doing is basically the following:
Build my dependencies and their transitive dependencies all from source.
Every time I hit a circular dependency (which happens more often than I would like), bootstrap in a binary version of said dependency.

Maven very much depends on an actual Maven repository. In order to keep it from running to Maven Central or any other third-parts repository, I create a Maven mirror pointing to the nix-store.
Maven will then attempts to find all artifacts there rather than the Internet.
This, however, means that I need to do some copying of artifacts into an `.m2` structure, as Maven seems to dislike symlinks.

In `all-packages.nix` I have defined namespaces for Maven plugins and Java packages/libraries, so that the default namespace is not cluttered up with things most users will not want to see. (Similar to other language-specific environments we have)

Note that this is very much a work-in-progress and is far from done.
For example, I want to remove the `poms.xml` file and place the expressions somewhere more sensible, probably into separate files, grouping only different versions of the same POM into a single file.
My ultimate goal is to build Maven itself as well as Gradle (another build tool) from source, including all their (transitive) dependencies.
So far I am still working on the first library, Apache Commons I/O.

I have not squashed git commits so far, so that a little bit of context can be provided by the messages.

I welcome any and all feedback, this is turning into much more work than I had anticipated and I would not want to go down this very long path and spend so much time and then end up having created an awful solution nobody wants :)
Don't be afraid to trash this.

Thanks, guys!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12770
base-commit: b90f0116cd9581ba713cb58a5d51e5cc537795b3

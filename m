From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eclipse: cleanup (#19723)
Date: Thu, 20 Oct 2016 19:33:08 +0000
Message-ID: <19728.c255205342@nixpkgs.nixlore.dev>
In-Reply-To: <19728@nixpkgs.nixlore.dev>
References: <19728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19728#issuecomment-255205342
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To check how up to date the versions are:

```
nix-env -qaP | grep eclipse
eclipses.eclipse-cpp-36                                   eclipse-cpp-3.6.2
eclipses.eclipse-cpp-37                                   eclipse-cpp-3.7
eclipses.eclipse-cpp-42                                   eclipse-cpp-4.2
eclipses.eclipse-cpp-43                                   eclipse-cpp-4.3.2
eclipses.eclipse-cpp-44                                   eclipse-cpp-4.4.2
eclipses.eclipse-cpp-45                                   eclipse-cpp-4.5.1
eclipses.eclipse-cpp-46                                   eclipse-cpp-4.6.0
jdtsdk                                                    eclipse-JDT-SDK-3.3.2
eclipses.eclipse-modeling-36                              eclipse-modeling-3.6.2
eclipses.eclipse-modeling-46                              eclipse-modeling-4.6
eclipses.eclipse-platform-45                              eclipse-platform-4.5
eclipses.eclipse-platform-451                             eclipse-platform-4.5.1
eclipses.eclipse-platform-452                             eclipse-platform-4.5.2
eclipses.eclipse-platform                                 eclipse-platform-4.6
eclipses.eclipse-scala-sdk-40                             eclipse-scala-sdk-4.0.0
eclipses.eclipse-sdk-35                                   eclipse-sdk-3.5.2
eclipses.eclipse-sdk-36                                   eclipse-sdk-3.6.2
eclipses.eclipse-sdk-37                                   eclipse-sdk-3.7
eclipses.eclipse-sdk-421                                  eclipse-sdk-4.2.1
eclipses.eclipse-sdk-422                                  eclipse-sdk-4.2.2
eclipses.eclipse-sdk-431                                  eclipse-sdk-4.3.1
eclipses.eclipse-sdk-44                                   eclipse-sdk-4.4
eclipses.eclipse-sdk-442                                  eclipse-sdk-4.4.2
eclipses.eclipse-sdk-45                                   eclipse-sdk-4.5
eclipses.eclipse-sdk-451                                  eclipse-sdk-4.5.1
eclipses.eclipse-sdk-452                                  eclipse-sdk-4.5.2
eclipses.eclipse-sdk-46                                   eclipse-sdk-4.6
```

Interestingly, platform is the expression where we only ship one version (at 3 patch levels)..
Since eclipses are not built on hydra, we should probably check which versions don't work anymore.

For example `jdtsdk`'s source is 404......

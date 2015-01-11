From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox test is failing
Date: Sun, 11 Jan 2015 15:04:36 +0000
Message-ID: <5708.c69497367@nixpkgs.nixlore.dev>
In-Reply-To: <5708@nixpkgs.nixlore.dev>
References: <5708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5708#issuecomment-69497367
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a diff and I get exactly the vbox hardened patch diff. For example:

```
--- /nix/store/glzyvwqarn9h6596daj1qm1nxiaykhc5-virtualbox-4.3.20-3.14.27/libexec/virtualbox/additions/src/vboxsf/include/iprt/mangling.h   1970-01-01 01:00:01.000000000 +0100
+++ /nix/store/mjbidb54wmmga9wym3mvvn05rchvppdr-virtualbox-4.3.20-3.14.27/libexec/virtualbox/additions/src/vboxsf/include/iprt/mangling.h   1970-01-01 01:00:01.000000000 +0100
@@ -1051,6 +1051,7 @@
 # define RTPathStripExt                                 RT_MANGLER(RTPathStripExt)
 # define RTPathStripFilename                            RT_MANGLER(RTPathStripFilename)
 # define RTPathStripTrailingSlash                       RT_MANGLER(RTPathStripTrailingSlash)
+# define RTPathSuidDir                                  RT_MANGLER(RTPathSuidDir)
 # define RTPathTemp                                     RT_MANGLER(RTPathTemp)
 # define RTPathTraverseList                             RT_MANGLER(RTPathTraverseList)
 # define RTPathUnlink                                   RT_MANGLER(RTPathUnlink)
@@ -1088,6 +1089,7 @@
 # define RTProcGetAffinityMask                          RT_MANGLER(RTProcGetAffinityMask)
 # define RTProcGetExecutablePath                        RT_MANGLER(RTProcGetExecutablePath)
 # define RTProcGetPriority                              RT_MANGLER(RTProcGetPriority)
+# define RTProcGetSuidPath                              RT_MANGLER(RTProcGetSuidPath)
 # define RTProcIsRunningByName                          RT_MANGLER(RTProcIsRunningByName)
 # define RTProcQueryParent                              RT_MANGLER(RTProcQueryParent)
 # define RTProcQueryUsername                            RT_MANGLER(RTProcQueryUsername)
```

So it appears that hydra does not build the hardened version.

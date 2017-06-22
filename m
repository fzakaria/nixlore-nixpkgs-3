From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pinentry-mac fails to build (doesn't finish 'Fill Info.plist')
Date: Thu, 22 Jun 2017 22:39:18 +0000
Message-ID: <26774.c310521991@nixpkgs.nixlore.dev>
In-Reply-To: <26774@nixpkgs.nixlore.dev>
References: <26774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26774#issuecomment-310521991
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably an issue with the script. Sadly it's hard to keep track of these things because it's not listed as a job in Hydra (see #25930). Here's the source of the script:

```sh
if [[ -d \"$DEPLOY_RESOURCES_DIR\" ]] ;then
  source \"$DEPLOY_RESOURCES_DIR/config/versioning.sh\"
else
  source \"$SRCROOT/Version.config\"
fi
[[ -n \"$VERSION\" ]] || { echo \"Missing Version!\"; exit 1; }

/usr/libexec/PlistBuddy \\
  -c \"Set CommitHash '${COMMIT_HASH:--}'\" \\
  -c \"Set BuildNumber '${BUILD_NUMBER:-0}'\" \\
  -c \"Set CFBundleVersion '${BUILD_VERSION:-0n}'\" \\
  -c \"Set CFBundleShortVersionString '$VERSION'\" \\
  "$BUILT_PRODUCTS_DIR/$INFOPLIST_PATH\" || exit 2
```

Are you sure you're not on nix 1.11.11? I believe that sandboxing is the default and that could be what's breaking it.

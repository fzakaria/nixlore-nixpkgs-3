From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exhibitor: init at 3.4.9
Date: Thu, 20 Jul 2017 13:34:59 +0000
Message-ID: <27508.c316704664@nixpkgs.nixlore.dev>
In-Reply-To: <27508@nixpkgs.nixlore.dev>
References: <27508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27508#issuecomment-316704664
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth it does look like Maven 3 still supports dependency ranges:

> Last but not least, Maven 3 inspects the POMs of all matching versions when processing version ranges to enable sophisticated conflict resolution.

from https://cwiki.apache.org/confluence/display/MAVEN/Maven+3.x+Compatibility+Notes#Maven3.xCompatibilityNotes-DependencyResolution

Which would require something like `mvn2nix` for anything that uses them. Perhaps we could rework `mvn2nix` to only spit out dependency versions for dependency ranges it encounters, and not bother for anything concrete. If we then only include versions rather than hashes for each dependency, the JSON file could get pretty small. We'd lose the ability to share specific jars across Nix builds but store optimization would handle that.

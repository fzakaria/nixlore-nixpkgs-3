From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [doc] remove indentation
Date: Fri, 31 Mar 2017 23:14:53 +0000
Message-ID: <24515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24515
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The standard in XML doc files in nixpkgs is not to use indentation.
The files changed by this commit were found by browsing the NixOS manual and spotting odd indentation in command listings, as well as spurious new lines at the end of such listings.
This commit should fix all these problems in the NixOS manual.

###### Remarks

- ~~This is going to seem odd but I did not test the resulting generated doc, even though I'm pretty sure that my fix is correct. So before merging this patch, someone should test this or instruct me on how to test.~~ I did test it following instructions found in the manual and I can confirm that the fix is correct.

- A lighter fix would have been to remove the indentation only for `<programlisting>`. Since the standard seems to be "no indentation", and in order to remind people not to use indentation, I rather chose to remove it entirely from the incriminated files.

- If the patch is considered OK, it should be merged quickly (and probably backported to 17.03) because it is likely to create a lot of merge conflicts if we wait too long and other people propose other improvements to the affected files.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24515
base-commit: 0a354c9ea55e2736307e279188ac341bc3b8d9e9

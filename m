From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Infinality breaks some fonts in Firefox
Date: Fri, 21 Jun 2013 16:40:50 +0000
Message-ID: <663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/663
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Firefox 21, I noticed that headlines on http://www.nytimes.com/pages/opinion/index.html and http://krugman.blogs.nytimes.com/ no longer appear. For example:

![missing-headlines](https://f.cloud.github.com/assets/1148549/688179/c61816a8-da8f-11e2-9008-d62dbb9460c9.png)

(The font in question is a webfont 'nyt-cheltenham-hinted-1' BTW.) If I run the same Firefox with a FreeType with useInfinality = false, I get the expected result:

![headlines](https://f.cloud.github.com/assets/1148549/688212/9c243574-da90-11e2-8250-acde1b8e71f4.png)

Updating Freetype to 2.4.12 and the Infinality patch to 2.4.12-20130514_01 makes the font appear, but some characters are rendered incorrectly:

![new-infinality](https://f.cloud.github.com/assets/1148549/688160/7eec936c-da8f-11e2-8471-44694d8cae26.png)

Maybe we should disable Infinality for the time being? (@vcunat)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/663

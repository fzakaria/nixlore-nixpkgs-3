From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/review: minimize comments when backport commit check is dismissed
Date: Sun, 20 Dec 2026 04:13:08 +0000
Message-ID: <604932.patch.1e81b3534cef@nixpkgs.nixlore.dev>
In-Reply-To: <604932@nixpkgs.nixlore.dev>
References: <604932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604932/commits/1e81b3534cefb2d368366e8a46072fccd24140b0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f551adf55b06052b1a17525b7a58c0ddc8e35d5a)
---
 .github/workflows/review.yml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/.github/workflows/review.yml b/.github/workflows/review.yml
index fbf373c55035..56f476250808 100644
--- a/.github/workflows/review.yml
+++ b/.github/workflows/review.yml
@@ -65,7 +65,10 @@ jobs:
                     // are encouraged to manually dismiss if they're not relevant.
                     // When a CI-generated review is dismissed, this job automatically minimizes
                     // it, preventing it from cluttering the PR.
-                    if (review.user?.login == 'github-actions[bot]' && review.state == 'DISMISSED')
+                    if (
+                      ['github-actions[bot]', 'nixpkgs-commit-check[bot]'].includes(review.user?.login) &&
+                      review.state == 'DISMISSED'
+                    )
                       return github.graphql(`
                         mutation($node_id:ID!) {
                           minimizeComment(input: {

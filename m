From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grimmory: 3.6.0 -> 3.7.0
Date: Mon, 21 Dec 2026 18:19:33 +0000
Message-ID: <605635.patch.f4ccbc0d36e6@nixpkgs.nixlore.dev>
In-Reply-To: <605635@nixpkgs.nixlore.dev>
References: <605635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605635/commits/f4ccbc0d36e6dac2a5ee0ca8bceaa77ce2dcdec3
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/grimmory-tools/grimmory/compare/v3.6.0...v3.7.0

Changelog: https://github.com/grimmory-tools/grimmory/releases/tag/v3.7.0

(cherry picked from commit 7a13721f0f876c266fa422b422cd5fc87ca5c4ae)
---
 pkgs/by-name/gr/grimmory/deps.json    | 137 +++++++++++++++++---------
 pkgs/by-name/gr/grimmory/frontend.nix |   2 +-
 pkgs/by-name/gr/grimmory/package.nix  |   4 +-
 3 files changed, 91 insertions(+), 52 deletions(-)

diff --git a/pkgs/by-name/gr/grimmory/deps.json b/pkgs/by-name/gr/grimmory/deps.json
index 3e41c7ec9a67..e96deba19c29 100644
--- a/pkgs/by-name/gr/grimmory/deps.json
+++ b/pkgs/by-name/gr/grimmory/deps.json
@@ -308,27 +308,27 @@
    "module": "sha256-apdONZuDSZJE4sUi/VlOknjOrVBa+JJ2bjoGQNyfjBc=",
    "pom": "sha256-iovk2xcIj+/QC8j5HwbeRCuke6J2GrDFo6jZAMvTwYA="
   },
-  "org/hibernate/orm#hibernate-core/7.4.17.Final": {
-   "jar": "sha256-IBw4dKwFmPbHphNB7KHJa73oH89rezC5bwhE+hiS4Is=",
-   "module": "sha256-ombdlDpVD0maY0PS1Ag6+12PhATG2wKMkwIN5GngszI=",
-   "pom": "sha256-O+5qOGcp2vXmlSU8mt33CIX1eziB70+fC/GeSf9thEg="
+  "org/hibernate/orm#hibernate-core/7.4.18.Final": {
+   "jar": "sha256-/bCPWijDXJFvGNuSh7TKRwp71zAjbszuUMTmilNZYxM=",
+   "module": "sha256-nR7J/urN+/0eptOjCFLqGKC+ElyV7f0ivs0LPuxZ49M=",
+   "pom": "sha256-zzTmDahjbWsrW6P9nLASRx/qixE3G1YCFFttPcsBbfA="
   },
-  "org/hibernate/orm#hibernate-gradle-plugin/7.4.17.Final": {
-   "jar": "sha256-5+D75rLit3hTo3USpJRB8bhB+ZBf4nOME1HjxBDQN6A=",
-   "module": "sha256-8kmFtJxoG2vtA9pbG0y/N9uX8Z01NlsOYGzXDJSHQ74=",
-   "pom": "sha256-WOb8cbZtw+C2QYbVkDklSe+hyfBzVmXmV/Q241cfUIA="
+  "org/hibernate/orm#hibernate-gradle-plugin/7.4.18.Final": {
+   "jar": "sha256-WwH7CTcbRH14mdxxM9OChKx1yWSg663LsJRbd1pG+Tw=",
+   "module": "sha256-MZtuJwvqLRGKKViWdVSUvpAZFXupl6+kTsd6Zr9kQuQ=",
+   "pom": "sha256-xNNnK0bDONOxBRx2qXLrldxegFKIxyy6DDWpkWHZDdE="
   },
-  "org/hibernate/orm#hibernate-platform/7.4.17.Final": {
-   "module": "sha256-ifiS0vEFRwumaca8hgV48rpTP4p+iwBMIEQISsKlAHM=",
-   "pom": "sha256-adrzhLSMHoQRw5hajO1VaRe4hZSioOJLC5NPXS3KxiA="
+  "org/hibernate/orm#hibernate-platform/7.4.18.Final": {
+   "module": "sha256-3lujJmOfxv2fNCqCmzrHNTZQtq+e36Nx3jTWIiu7www=",
+   "pom": "sha256-IMBqBnA+ZLbvWeoAW+XWLUNyJiSukIaS5QHO01nWVkw="
   },
-  "org/hibernate/orm#hibernate-reveng/7.4.17.Final": {
-   "jar": "sha256-ETh1ommWI/lclqTa9BSEpMda5z9MrM0KwJ/xc/TKjZ4=",
-   "module": "sha256-TT0QlaFYjzoIw92f9yN6EYxJ+no2d4bpPq2WsUpeJho=",
-   "pom": "sha256-n22MFyyJ1/QyDvDq/lC6RwgB0D6eY3scGo5RuMg5AAU="
+  "org/hibernate/orm#hibernate-reveng/7.4.18.Final": {
+   "jar": "sha256-wLMCBZFq/3KQRNLVTPw8FdW9Cf69VEwpEuXUKyN1i1I=",
+   "module": "sha256-1cMMBzn5fZh9l8yyUY8XLoX1eHUE+nEt/qj/VTxlfqM=",
+   "pom": "sha256-YzkLecgpZf1eL9AQG3MuViEx9sUeTbs3LGCVp/9RpRo="
   },
-  "org/hibernate/orm#org.hibernate.orm.gradle.plugin/7.4.17.Final": {
-   "pom": "sha256-2tSgSJWko5BbemjGUe+RT+NM+SbS0MaLhrjjQSkWo1Q="
+  "org/hibernate/orm#org.hibernate.orm.gradle.plugin/7.4.18.Final": {
+   "pom": "sha256-XscrMFBLpz7Fdz1MIrxfK0qITf8fRwoNTJwEujUL8gE="
   },
   "org/jboss#jboss-parent/42": {
    "pom": "sha256-5BJ27+NQkFTLpBl7PWNgxR3Ve8ZA3eSM832vqkWgnDs="
@@ -571,9 +571,9 @@
    "jar": "sha256-5/rSpRaE3kEO08IQI9XYnWSdulyhz1Att/r9L5u7rsI=",
    "pom": "sha256-CsMqFPa4yqqjtm3wkMhPN+/tvoenXIynnP7sciJeDxs="
   },
-  "com/nimbusds#nimbus-jose-jwt/10.11": {
-   "jar": "sha256-QxdQTzcV9/iaE1LxQUCQ2u6LBQrw4pJg3Fz9am/1R/Q=",
-   "pom": "sha256-6sXpOXiJjzom7gWalXYjva+ieGlaAAjO9Wk9DNP5nQ4="
+  "com/nimbusds#nimbus-jose-jwt/10.11.1": {
+   "jar": "sha256-/9aj1GUu9LwLw7aI1jEk6XpeZ/nd0kpk8jbjyY9k18Q=",
+   "pom": "sha256-Hj1K/8JOqstkPhdlJDqQIPaKk/4p+TTVDY0lO9//pBc="
   },
   "com/querydsl#querydsl-bom/5.1.0": {
    "pom": "sha256-iFPc4TLJ7OTClcf01PPCgy7uDX1EkwhwwGZvpyBDylY="
@@ -588,12 +588,18 @@
    "pom": "sha256-1jho/rU77+rllElNMpv6q9WM2cbwgYsaHaq4ntIEt4Y="
   },
   "com/sun/istack#istack-commons-runtime/4.1.2": {
-   "jar": "sha256-f9Z5I2H03QD4xWr0ogzswAZt7qSo897Dg0ivI/wilu4=",
    "pom": "sha256-EiKikL7dtvbpK8mZvOvDaW/NbXIhWFbSJHJ6e8LcOso="
   },
+  "com/sun/istack#istack-commons-runtime/4.1.3": {
+   "jar": "sha256-4x4VCYHL/+DcmZxbDY8KvUyT9L7ah6djfN3cbAnrD88=",
+   "pom": "sha256-ykBOfGjHq3tAQHw7ygnkTXQZhn4jSa5IgIGsgf4cN3A="
+  },
   "com/sun/istack#istack-commons/4.1.2": {
    "pom": "sha256-2Ig+twNkcB2uDjdEnIj9knUResPYYEDonxvj6dR+nJ0="
   },
+  "com/sun/istack#istack-commons/4.1.3": {
+   "pom": "sha256-YWMHkYfTu0MoKAtNPKlUurXf3PpfmYH13FVRy5x+r0U="
+  },
   "com/twelvemonkeys#twelvemonkeys/3.15.3": {
    "pom": "sha256-Cwcxrx0Cn+H201d1HALO1DIA/YJOnj1ayXcK5b6/elo="
   },
@@ -785,10 +791,16 @@
   "jakarta/xml/bind#jakarta.xml.bind-api-parent/4.0.5": {
    "pom": "sha256-aOeMIak0zTerSMB6lap/jLuYyvz6K7nvktVDmazNvxU="
   },
+  "jakarta/xml/bind#jakarta.xml.bind-api-parent/4.0.6": {
+   "pom": "sha256-/rv69gaDTY+23fzCEy4TJR7H9k9A0woWLr7VOhwe06I="
+  },
   "jakarta/xml/bind#jakarta.xml.bind-api/4.0.5": {
-   "jar": "sha256-XkibbIdMQRngA/8UA9tSPuOolZ7EmfPeKedyRe/M8hY=",
    "pom": "sha256-WW9lSUZRt561ibL1eaVob6vNXLto8skowc82A0HWjBY="
   },
+  "jakarta/xml/bind#jakarta.xml.bind-api/4.0.6": {
+   "jar": "sha256-JC5I4sDCQ7z0otXJQkIEDrora/fMid2Of902lZyHSg0=",
+   "pom": "sha256-/fcy1Le0WOAfYkWv1ECR1NxBGCt6L9rfzJuUb7rPkSA="
+  },
   "net/bytebuddy#byte-buddy-agent/1.18.17": {
    "jar": "sha256-TXL0kbJy9GHZR2AYqtoBn6Nm3bB6b+7Ok0C7W1q2S90=",
    "pom": "sha256-M9oLxW+Ej6FjDzeJNuNqvelmRPpM0QIs7/x9FbWd1Bc="
@@ -1007,6 +1019,9 @@
   "org/eclipse/ee4j#project/2.0.5": {
    "pom": "sha256-HrMP5p/Xv8+dJKgzxBplue4TOX2V59HxQLMpTO5xajc="
   },
+  "org/eclipse/ee4j#project/2.0.6": {
+   "pom": "sha256-60dzm5MnBnTBWaNE49AGbmAoEz/OwMWPtZJKOc8tVwc="
+  },
   "org/eclipse/jetty#jetty-bom/12.1.14": {
    "pom": "sha256-ErjQh4p+r9nx3npQ7S50KIHDIKkKlwVG4+Z7Jp3QP08="
   },
@@ -1035,31 +1050,55 @@
    "module": "sha256-uv5stO4NNHrX+EoIyai39Ces+0r6d2yk+Akl5jLn9JE=",
    "pom": "sha256-9v34gyNIF3mHkOzZJPwNBcDD4gFRyf28cBlKXcG/NjY="
   },
+  "org/glassfish/jaxb#jaxb-bom-ext/4.0.10": {
+   "pom": "sha256-wsgmAg4y+/CXvbkb7xSPWbPq1ldPSzFs8DrgUIeoYmk="
+  },
   "org/glassfish/jaxb#jaxb-bom-ext/4.0.9": {
    "pom": "sha256-8bl82lzgJEeipa5UjKBWLAmnG5EIPAKiYNvyNqxmNJA="
   },
+  "org/glassfish/jaxb#jaxb-bom/4.0.10": {
+   "pom": "sha256-rxHXZzmzgAIfGyDbgRw8j9Y8Nrk+2tts5l/UjQmNvPk="
+  },
   "org/glassfish/jaxb#jaxb-bom/4.0.9": {
    "pom": "sha256-pPfemUCluPrtNJHTbb5wzuZ0Uv56hk81AeZUERDzfR4="
   },
+  "org/glassfish/jaxb#jaxb-core/4.0.10": {
+   "jar": "sha256-+2+l2FzHIWN7Z1xgmF3HXuTFie+nZQg9r+haLi4pOHM=",
+   "pom": "sha256-ymytN99ei5R6n8+WayS65HQKGrcAVG/XmM29J7Zf0vA="
+  },
   "org/glassfish/jaxb#jaxb-core/4.0.9": {
-   "jar": "sha256-awFN8l0iyERswt8KN4xbITd0fxl6cx2Z6yTHVrJvfo0=",
    "pom": "sha256-+QDM5DwGWuj4ATI8Gthb/aVvwqjqaAjHBUsQaSC5ksQ="
   },
+  "org/glassfish/jaxb#jaxb-parent/4.0.10": {
+   "pom": "sha256-vWLXeQP32iFiu758Y4FnI0CHQebF8g2ppGWrQOheItU="
+  },
   "org/glassfish/jaxb#jaxb-parent/4.0.9": {
    "pom": "sha256-+mM/q81Mkl5U+S7evaE7BI1jQSSUCnZN+7COcxJIGm8="
   },
+  "org/glassfish/jaxb#jaxb-runtime-parent/4.0.10": {
+   "pom": "sha256-Te9WqBcFRJnEyQcSIaQqsJR6Xh9EQZ3ytjrQ4bKhjhQ="
+  },
   "org/glassfish/jaxb#jaxb-runtime-parent/4.0.9": {
    "pom": "sha256-PiKl0qtVnG6O+jzqptR3C5v0r+HJOsqSQhfUeUIiJno="
   },
+  "org/glassfish/jaxb#jaxb-runtime/4.0.10": {
+   "jar": "sha256-aeoH9SRmoQ66IESJmZ4HREo/LQ6tBy3TQY8aGVtU46U=",
+   "pom": "sha256-9iMFpCCiMGupmHX2nh8QxQMsw9C9OQX55uMhe9FFkig="
+  },
   "org/glassfish/jaxb#jaxb-runtime/4.0.9": {
-   "jar": "sha256-k+Cbcxa2r2jW4gg+TCl9ryjolX9F1yUHevgSwLEsOas=",
    "pom": "sha256-1lga0jSVtXO747JTd0sjc1wAVXoaAASjq3sj8FVqZvQ="
   },
+  "org/glassfish/jaxb#jaxb-txw-parent/4.0.10": {
+   "pom": "sha256-4IPr9M/qGr58kuEfFAHKKt29QtTEI+5mE/NFLc0O0Q0="
+  },
   "org/glassfish/jaxb#jaxb-txw-parent/4.0.9": {
    "pom": "sha256-rm3dHBLXcIhX7PwYTRJfrcdisryp5n5iVRadyTUXz6A="
   },
+  "org/glassfish/jaxb#txw2/4.0.10": {
+   "jar": "sha256-3sm3BCglnNlIPkraS250KDrbsVz4whjuhiVjUotlmC8=",
+   "pom": "sha256-KuVSOISd2KcjwZgnsixImhyvg5A84K4BDC9M7hOjwmY="
+  },
   "org/glassfish/jaxb#txw2/4.0.9": {
-   "jar": "sha256-1jQ+WUXYcmbKTol0oKKoduG9FHoA+2XtPy4aOgDzqCo=",
    "pom": "sha256-sPRrhp71rPlXdQbuAx8isAofN4ScLHG4oCJI8Svn5FY="
   },
   "org/glassfish/jersey#jersey-bom/4.0.3": {
@@ -1099,18 +1138,18 @@
    "module": "sha256-DYxUSQCQgL71vfxEHDjKh5vToE6tC6U1P38Z3zMTwxM=",
    "pom": "sha256-ecxVrWQCXJi1jMQVrSy8Qya9yrMMRc4RS8bEOo28UJ0="
   },
-  "org/hibernate/orm#hibernate-core/7.4.17.Final": {
-   "jar": "sha256-IBw4dKwFmPbHphNB7KHJa73oH89rezC5bwhE+hiS4Is=",
-   "module": "sha256-ombdlDpVD0maY0PS1Ag6+12PhATG2wKMkwIN5GngszI=",
-   "pom": "sha256-O+5qOGcp2vXmlSU8mt33CIX1eziB70+fC/GeSf9thEg="
+  "org/hibernate/orm#hibernate-core/7.4.18.Final": {
+   "jar": "sha256-/bCPWijDXJFvGNuSh7TKRwp71zAjbszuUMTmilNZYxM=",
+   "module": "sha256-nR7J/urN+/0eptOjCFLqGKC+ElyV7f0ivs0LPuxZ49M=",
+   "pom": "sha256-zzTmDahjbWsrW6P9nLASRx/qixE3G1YCFFttPcsBbfA="
   },
   "org/hibernate/orm#hibernate-platform/7.4.15.Final": {
    "module": "sha256-fE8Cwn+hyM485y1bH22lRIjf6STMGz5kWVNFpAktRtY=",
    "pom": "sha256-JsmnJ1eizhqG+3afkYcBXPGpuPxe2WGpDLgLM2lHD3o="
   },
-  "org/hibernate/orm#hibernate-platform/7.4.17.Final": {
-   "module": "sha256-ifiS0vEFRwumaca8hgV48rpTP4p+iwBMIEQISsKlAHM=",
-   "pom": "sha256-adrzhLSMHoQRw5hajO1VaRe4hZSioOJLC5NPXS3KxiA="
+  "org/hibernate/orm#hibernate-platform/7.4.18.Final": {
+   "module": "sha256-3lujJmOfxv2fNCqCmzrHNTZQtq+e36Nx3jTWIiu7www=",
+   "pom": "sha256-IMBqBnA+ZLbvWeoAW+XWLUNyJiSukIaS5QHO01nWVkw="
   },
   "org/hibernate/validator#hibernate-validator/9.1.6.Final": {
    "jar": "sha256-z9KMABxybbek/2jCXIz+TPha8GfLBo/KU5wz1JIzn/Y=",
@@ -1390,16 +1429,16 @@
   "org/sonatype/oss#oss-parent/9": {
    "pom": "sha256-+0AmX5glSCEv+C42LllzKyGH7G8NgBgohcFO8fmCgno="
   },
-  "org/springdoc#springdoc-openapi-starter-common/3.2.1": {
-   "jar": "sha256-hYDwuebWj9xSuXSjGQcUVTo0NLnxCgrj7Ym/xB2+uz4=",
-   "pom": "sha256-PgQE+rOCUHwviNxaodYDB3Qqop8jQbiZpGhYt1GMYm4="
+  "org/springdoc#springdoc-openapi-starter-common/3.3.0": {
+   "jar": "sha256-4/jO02hv/3O02CGkz2V0RLnBs/rQ3V1WvdOWifUTn40=",
+   "pom": "sha256-xef6oIlLscSWcf7Uxw2vk6mXKX7zU/SBnQBDru3x+gU="
   },
-  "org/springdoc#springdoc-openapi-starter-webmvc-api/3.2.1": {
-   "jar": "sha256-4EbTh8RODJgb7pG6YQYpj0XWAtlG6eb9xBtDWlHjJPo=",
-   "pom": "sha256-cG7VBrlUOyCgUvi6n7ldEeDThYZEY5m6B21tmSHX5mM="
+  "org/springdoc#springdoc-openapi-starter-webmvc-api/3.3.0": {
+   "jar": "sha256-al2aStePqNQCI+NYwpKAPPDO5IJ02t15F+sqKl2OJf4=",
+   "pom": "sha256-pQ+1GxkykhfBrzJh8OueSNEe8721HtscxF+U6Iq8lTY="
   },
-  "org/springdoc#springdoc-openapi/3.2.1": {
-   "pom": "sha256-51oSU6XBJ5NlvpyFRKC2qtSECR5Opn4qCWTstYcQeEs="
+  "org/springdoc#springdoc-openapi/3.3.0": {
+   "pom": "sha256-ncRi6XGNb47T/Ty8dkakq92Ny5e61fyjB4k6occG1qE="
   },
   "org/springframework#spring-aop/7.1.0": {
    "jar": "sha256-MIMtt7QP5nomS4oHc0xzGCbTnFz38wlDcQMe8s1Xky0=",
@@ -1484,8 +1523,8 @@
    "module": "sha256-0FkdPj9UpqrC/6TTQayXUWwHN+es62S3s+7hZrooXMQ=",
    "pom": "sha256-RyKPopV6wmmVxMwEU+jjKULeKxW02Tr9TlsJXLcnCnI="
   },
-  "org/springframework/ai#spring-ai-bom/2.0.2": {
-   "pom": "sha256-xhxUoj09/4KwmZGYQo2wAjIWuW+v9da221qFqvBKjIQ="
+  "org/springframework/ai#spring-ai-bom/2.1.0": {
+   "pom": "sha256-MwFH5FZc66dEAkWls25rRDDzmrdTUrBnRwz+pHUyCK4="
   },
   "org/springframework/amqp#spring-amqp-bom/4.2.0": {
    "module": "sha256-S4GacSt3BesLw6ZOhvEtsc0gQURU+19BC4wDS4YBGbA=",
@@ -1740,11 +1779,11 @@
    "module": "sha256-0ZSkfN+p99TCyb0mjU4veWw0FOm/oU86/BB3Fn/y2Pk=",
    "pom": "sha256-VbrCgtuOZST65zyb6K9Ada0DMJYz/Aqt05+Ec85gLfo="
   },
-  "org/springframework/cloud#spring-cloud-dependencies-parent/5.0.4": {
-   "pom": "sha256-Yer2ZJ2im7qZu3zCMwH+PMqQtKi01U5/22Biy6d6eTc="
+  "org/springframework/cloud#spring-cloud-dependencies-parent/5.1.0": {
+   "pom": "sha256-QvR5J0jjZm+kdZjkXyoq6h93oxqxLAAlSeytTPWQymY="
   },
-  "org/springframework/cloud#spring-cloud-function-dependencies/5.0.5": {
-   "pom": "sha256-jaYqznOWK0RZ0S6wr1y92kzmqfsU9JIX0tteDCiGJTU="
+  "org/springframework/cloud#spring-cloud-function-dependencies/5.1.0": {
+   "pom": "sha256-0Jg110JpgoWFPa0N7//d9QqOuZdelgOvT8zr3s/jVB4="
   },
   "org/springframework/data#spring-data-bom/2026.1.0": {
    "pom": "sha256-i+3es55kZ5mtAjuPRL4bKdOokY83QqiYf8OMOGmMRQw="
@@ -1827,9 +1866,9 @@
    "jar": "sha256-BGb0gTQ9XzUKkSdM17+YQwjLr5DXBiR/0c9LGoAQwuE=",
    "pom": "sha256-eIOaqo402hxIPetX5PODqARaus2lVJvHmEDyV5SWMQM="
   },
-  "org/tukaani#xz/1.12": {
-   "jar": "sha256-PhWKh71z2K+0tugjnAE7fQScSFY/RYYM6ZzS5EjPSms=",
-   "pom": "sha256-k3tE2GnAWcOfB64ZTYzWIZ9a6/IgDvlwfwtQt4N9ooE="
+  "org/tukaani#xz/1.13": {
+   "jar": "sha256-9wri5AY8El0uumV1LhZkRSORYrqPDNxgIwoIwbaQLiw=",
+   "pom": "sha256-9MjONzpdkMaTRYZIiMe3+fCbSKZMeanx3/ij4UeOBAE="
   },
   "org/xmlunit#xmlunit-core/2.14.0": {
    "jar": "sha256-k/l14rseNdtaiMaH54mf2FDnxtiDoq+gEa3NemcetyQ=",
diff --git a/pkgs/by-name/gr/grimmory/frontend.nix b/pkgs/by-name/gr/grimmory/frontend.nix
index 622597a5ac90..a31ec569d3df 100644
--- a/pkgs/by-name/gr/grimmory/frontend.nix
+++ b/pkgs/by-name/gr/grimmory/frontend.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 5;
-    hash = "sha256-a/KCdzbYl9IFeu8vmel5uwkIGP+Viz30e6fjM+/lSkA=";
+    hash = "sha256-ADXi/0yxgCb5zziBtA23qX8VfZuirKRIv4jkJiEjEHI=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/gr/grimmory/package.nix b/pkgs/by-name/gr/grimmory/package.nix
index 4b433ff15d60..679e6506ade1 100644
--- a/pkgs/by-name/gr/grimmory/package.nix
+++ b/pkgs/by-name/gr/grimmory/package.nix
@@ -17,12 +17,12 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "grimmory";
-  version = "3.6.0";
+  version = "3.7.0";
   src = fetchFromGitHub {
     owner = "grimmory-tools";
     repo = "grimmory";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Cx1R7JZjEwzAQ99Xf5WvcQXALwOtaYX/DRvC2Q/HbjI=";
+    hash = "sha256-WYB/loCWch0sR8G6MkqD0QG2taz6o7r7D0S7QH6MnPA=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/backend";

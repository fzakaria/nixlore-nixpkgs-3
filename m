From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remote Code Execution vuln in Apache Commons Collections 3.x<3.2.2 & 4.x<4.1
Date: Wed, 08 Mar 2017 12:58:44 +0000
Message-ID: <23637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23637
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
This vulnerability has been around [since 2015](https://foxglovesecurity.com/2015/11/06/what-do-weblogic-websphere-jboss-jenkins-opennms-and-your-application-have-in-common-this-vulnerability/) and was previously mentioned in security round-up #18856 (as LWN vuln #682387).

- Apache Commons Collection [announce is here](https://commons.apache.org/proper/commons-collections/security-reports.html)
- See also [their blog entry](https://blogs.apache.org/foundation/entry/apache_commons_statement_to_widespread)

Related CVEs are `CVE-2015-4852` for Oracle Weblogic and `CVE-2015-7501` for JBoss.

Recently Google raised awareness that this was still an issue as `commons-collections` are embedded into a lot of open source products and vulnerable versions were still used. They took on GitHub to propose corrective PRs through an operation they called _Operation Rosehub_. As explained in [this blog post](https://opensource.googleblog.com/2017/03/operation-rosehub.html).
The San Francisco Municipal Transportation Agency was hacked because of this.


## How to fix
- Packages using `commons-collections` v3.x needs to upgrade to **v3.2.2**
- Packages using `commons-collections` v4.0 needs to upgrade to **v4.1**


## Packages affected
* `JBoss 7.1.1` : includes commons-collections 3.2.1
* `Apache Mesos 1.1.0` : depends on 3.x before 3.2.2
* `Chronos` : already marked as broken but would be affected

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23637

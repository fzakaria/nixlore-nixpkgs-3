From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] docbook -> org
Date: Tue, 29 Oct 2019 12:01:52 +0000
Message-ID: <72244.patch.84b9ec98e482@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/84b9ec98e482a51d961dd2f399270ea42a91a372
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/contributing/submitting-changes.org | 327 ++++++++++++++++++
 doc/contributing/submitting-changes.xml | 430 ------------------------
 2 files changed, 327 insertions(+), 430 deletions(-)
 create mode 100644 doc/contributing/submitting-changes.org
 delete mode 100644 doc/contributing/submitting-changes.xml

diff --git a/doc/contributing/submitting-changes.org b/doc/contributing/submitting-changes.org
new file mode 100644
index 000000000000..0ff242d0d1ed
--- /dev/null
+++ b/doc/contributing/submitting-changes.org
@@ -0,0 +1,327 @@
+* Submitting changes
+  :PROPERTIES:
+  :CUSTOM_ID: chap-submitting-changes
+  :END:
+
+* Making patches
+  :PROPERTIES:
+  :CUSTOM_ID: submitting-changes-making-patches
+  :END:
+
+- Read [[https://nixos.org/nixpkgs/manual/][Manual (How to write
+  packages for Nix)]].
+
+- Fork the repository on GitHub.
+
+- Create a branch for your future fix.
+
+  - You can make branch from a commit of your local =nixos-version=.
+    That will help you to avoid additional local compilations. Because
+    you will receive packages from binary cache.
+
+    - For example: =nixos-version= returns =15.05.git.0998212 (Dingo)=.
+      So you can do:
+
+    #+BEGIN_EXAMPLE
+      $ git checkout 0998212
+      $ git checkout -b 'fix/pkg-name-update'
+    #+END_EXAMPLE
+
+  - Please avoid working directly on the =master= branch.
+
+- Make commits of logical units.
+
+  - If you removed pkgs, made some major NixOS changes etc., write about
+    them in =nixos/doc/manual/release-notes/rl-unstable.xml=.
+
+- Check for unnecessary whitespace with =git diff --check= before
+  committing.
+
+- Format the commit in a following way:
+
+  #+BEGIN_EXAMPLE
+    (pkg-name | nixos/<module>): (from -> to | init at version | refactor | etc)
+    Additional information.
+  #+END_EXAMPLE
+
+  - Examples:
+
+    - =nginx: init at 2.0.1=
+
+    - =firefox: 54.0.1 -> 55.0=
+
+    - =nixos/hydra: add bazBaz option=
+
+    - =nixos/nginx: refactor config generation=
+
+- Test your changes. If you work with
+
+  - nixpkgs:
+
+    - update pkg ->
+
+      - =nix-env -i pkg-name -f <path to your local nixpkgs folder>=
+
+    - add pkg ->
+
+      - Make sure it's in =pkgs/top-level/all-packages.nix=
+
+      - =nix-env -i pkg-name -f <path to your local nixpkgs folder>=
+
+    - /If you don't want to install pkg in you profile/.
+
+      - =nix-build -A pkg-attribute-name <path to your local nixpkgs folder>/default.nix=
+        and check results in the folder =result=. It will appear in the
+        same directory where you did =nix-build=.
+
+    - If you did =nix-env -i pkg-name= you can do =nix-env -e pkg-name=
+      to uninstall it from your system.
+
+  - NixOS and its modules:
+
+    - You can add new module to your NixOS configuration file (usually
+      it's =/etc/nixos/configuration.nix=). And do
+      =sudo nixos-rebuild test -I nixpkgs=<path to your local nixpkgs folder> --fast=.
+
+- If you have commits =pkg-name: oh, forgot to insert whitespace=:
+  squash commits in this case. Use =git rebase -i=.
+
+- Rebase you branch against current =master=.
+
+* Submitting changes
+  :PROPERTIES:
+  :CUSTOM_ID: submitting-changes-submitting-changes
+  :END:
+
+- Push your changes to your fork of nixpkgs.
+
+- Create pull request:
+
+  - Write the title in format
+    =(pkg-name | nixos/<module>): improvement=.
+
+    - If you update the pkg, write versions =from -> to=.
+
+  - Write in comment if you have tested your patch. Do not rely much on
+    =TravisCI=.
+
+  - If you make an improvement, write about your motivation.
+
+  - Notify maintainers of the package. For example add to the message:
+    =cc @jagajaga @domenkozar=.
+
+* Pull Request Template
+  :PROPERTIES:
+  :CUSTOM_ID: submitting-changes-pull-request-template
+  :END:
+
+The pull request template helps determine what steps have been made for
+a contribution so far, and will help guide maintainers on the status of
+a change. The motivation section of the PR should include any extra
+details the title does not address and link any existing issues related
+to the pull request.
+
+When a PR is created, it will be pre-populated with some checkboxes
+detailed below:
+
+** Tested using sandboxing
+   :PROPERTIES:
+   :CUSTOM_ID: submitting-changes-tested-with-sandbox
+   :END:
+
+When sandbox builds are enabled, Nix will setup an isolated environment
+for each build process. It is used to remove further hidden dependencies
+set by the build environment to improve reproducibility. This includes
+access to the network during the build outside of =fetch*= functions and
+files outside the Nix store. Depending on the operating system access to
+other resources are blocked as well (ex. inter process communication is
+isolated on Linux); see
+[[https://nixos.org/nix/manual/#conf-sandbox][sandbox]] in Nix manual
+for details.
+
+Sandboxing is not enabled by default in Nix due to a small performance
+hit on each build. In pull requests for
+[[https://github.com/NixOS/nixpkgs/][nixpkgs]] people are asked to test
+builds with sandboxing enabled (see =Tested using sandboxing= in the
+pull request template) because in[[https://nixos.org/hydra/]] sandboxing
+is also used.
+
+Depending if you use NixOS or other platforms you can use one of the
+following methods to enable sandboxing *before* building the package:
+
+- *Globally enable sandboxing on NixOS*: add the following to
+  =configuration.nix=
+
+  #+BEGIN_EXAMPLE
+    nix.useSandbox = true;
+  #+END_EXAMPLE
+
+- *Globally enable sandboxing on non-NixOS platforms*: add the following
+  to: =/etc/nix/nix.conf=
+
+  #+BEGIN_EXAMPLE
+    sandbox = true
+  #+END_EXAMPLE
+
+** Built on platform(s)
+   :PROPERTIES:
+   :CUSTOM_ID: submitting-changes-platform-diversity
+   :END:
+
+Many Nix packages are designed to run on multiple platforms. As such,
+it's important to let the maintainer know which platforms your changes
+have been tested on. It's not always practical to test a change on all
+platforms, and is not required for a pull request to be merged. Only
+check the systems you tested the build on in this section.
+
+** Tested via one or more NixOS test(s) if existing and applicable for
+the change (look inside nixos/tests)
+   :PROPERTIES:
+   :CUSTOM_ID: submitting-changes-nixos-tests
+   :END:
+
+Packages with automated tests are much more likely to be merged in a
+timely fashion because it doesn't require as much manual testing by the
+maintainer to verify the functionality of the package. If there are
+existing tests for the package, they should be run to verify your
+changes do not break the tests. Tests only apply to packages with NixOS
+modules defined and can only be run on Linux. For more details on
+writing and running tests, see the
+[[https://nixos.org/nixos/manual/index.html#sec-nixos-tests][section in
+the NixOS manual]].
+
+** Tested compilation of all pkgs that depend on this change using
+=nix-review=
+   :PROPERTIES:
+   :CUSTOM_ID: submitting-changes-tested-compilation
+   :END:
+
+If you are updating a package's version, you can use nix-review to make
+sure all packages that depend on the updated package still compile
+correctly. The =nix-review= utility can look for and build all
+dependencies either based on uncommited changes with the =wip= option or
+specifying a github pull request number.
+
+review changes from pull request number 12345:
+
+#+BEGIN_EXAMPLE
+  nix-shell -p nix-review --run "nix-review pr 12345"
+#+END_EXAMPLE
+
+review uncommitted changes:
+
+#+BEGIN_EXAMPLE
+  nix-shell -p nix-review --run "nix-review wip"
+#+END_EXAMPLE
+
+** Tested execution of all binary files (usually in =./result/bin/=)
+   :PROPERTIES:
+   :CUSTOM_ID: submitting-changes-tested-execution
+   :END:
+
+It's important to test any executables generated by a build when you
+change or create a package in nixpkgs. This can be done by looking in
+=./result/bin= and running any files in there, or at a minimum, the main
+executable for the package. For example, if you make a change to
+texlive, you probably would only check the binaries associated with the
+change you made rather than testing all of them.
+
+** Meets Nixpkgs contribution standards
+   :PROPERTIES:
+   :CUSTOM_ID: submitting-changes-contribution-standards
+   :END:
+
+The last checkbox is fits
+[[https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md][CONTRIBUTING.md]].
+The contributing document has detailed information on standards the Nix
+community has for commit messages, reviews, licensing of contributions
+you make to the project, etc... Everyone should read and understand the
+standards the community has for contributing before submitting a pull
+request.
+
+* Hotfixing pull requests
+  :PROPERTIES:
+  :CUSTOM_ID: submitting-changes-hotfixing-pull-requests
+  :END:
+
+- Make the appropriate changes in you branch.
+
+- Don't create additional commits, do
+
+  - =git rebase -i=
+
+  - =git push --force= to your branch.
+
+* Commit policy
+  :PROPERTIES:
+  :CUSTOM_ID: submitting-changes-commit-policy
+  :END:
+
+- Commits must be sufficiently tested before being merged, both for the
+  master and staging branches.
+
+- Hydra builds for master and staging should not be used as testing
+  platform, it's a build farm for changes that have been already tested.
+
+- When changing the bootloader installation process, extra care must be
+  taken. Grub installations cannot be rolled back, hence changes may
+  break people's installations forever. For any non-trivial change to
+  the bootloader please file a PR asking for review, especially from
+  @edolstra.
+
+** Master branch
+   :PROPERTIES:
+   :CUSTOM_ID: submitting-changes-master-branch
+   :END:
+
+The =master= branch is the main development branch. It should only see
+non-breaking commits that do not cause mass rebuilds.
+
+** Staging branch
+   :PROPERTIES:
+   :CUSTOM_ID: submitting-changes-staging-branch
+   :END:
+
+The =staging= branch is a development branch where mass-rebuilds go. It
+should only see non-breaking mass-rebuild commits. That means it is not
+to be used for testing, and changes must have been well tested already.
+If the branch is already in a broken state, please refrain from adding
+extra new breakages.
+
+** Staging-next branch
+   :PROPERTIES:
+   :CUSTOM_ID: submitting-changes-staging-next-branch
+   :END:
+
+The =staging-next= branch is for stabilizing mass-rebuilds submitted to
+the =staging= branch prior to merging them into =master=. Mass-rebuilds
+should go via the =staging= branch. It should only see non-breaking
+commits that are fixing issues blocking it from being merged into the
+=master = branch.
+
+If the branch is already in a broken state, please refrain from adding
+extra new breakages. Stabilize it for a few days and then merge into
+master.
+
+** Stable release branches
+   :PROPERTIES:
+   :CUSTOM_ID: submitting-changes-stable-release-branches
+   :END:
+
+- If you're cherry-picking a commit to a stable release branch, always
+  use =git cherry-pick -xe= and ensure the message contains a clear
+  description about why this needs to be included in the stable branch.
+
+  An example of a cherry-picked commit would look like this:
+
+  #+BEGIN_EXAMPLE
+    nixos: Refactor the world.
+
+    The original commit message describing the reason why the world was torn apart.
+
+    (cherry picked from commit abcdef)
+    Reason: I just had a gut feeling that this would also be wanted by people from
+    the stone age.
+  #+END_EXAMPLE
+
+
diff --git a/doc/contributing/submitting-changes.xml b/doc/contributing/submitting-changes.xml
deleted file mode 100644
index f09711624117..000000000000
--- a/doc/contributing/submitting-changes.xml
+++ /dev/null
@@ -1,430 +0,0 @@
-<chapter xmlns="http://docbook.org/ns/docbook"
-         xmlns:xlink="http://www.w3.org/1999/xlink"
-         xml:id="chap-submitting-changes">
- <title>Submitting changes</title>
- <section xml:id="submitting-changes-making-patches">
-  <title>Making patches</title>
-
-  <itemizedlist>
-   <listitem>
-    <para>
-     Read <link xlink:href="https://nixos.org/nixpkgs/manual/">Manual (How to write packages for Nix)</link>.
-    </para>
-   </listitem>
-   <listitem>
-    <para>
-     Fork the repository on GitHub.
-    </para>
-   </listitem>
-   <listitem>
-    <para>
-     Create a branch for your future fix.
-     <itemizedlist>
-      <listitem>
-       <para>
-        You can make branch from a commit of your local <command>nixos-version</command>. That will help you to avoid additional local compilations. Because you will receive packages from binary cache.
-        <itemizedlist>
-         <listitem>
-          <para>
-           For example: <command>nixos-version</command> returns <command>15.05.git.0998212 (Dingo)</command>. So you can do:
-          </para>
-         </listitem>
-        </itemizedlist>
-<screen>
-<prompt>$ </prompt>git checkout 0998212
-<prompt>$ </prompt>git checkout -b 'fix/pkg-name-update'
-</screen>
-       </para>
-      </listitem>
-      <listitem>
-       <para>
-        Please avoid working directly on the <command>master</command> branch.
-       </para>
-      </listitem>
-     </itemizedlist>
-    </para>
-   </listitem>
-   <listitem>
-    <para>
-     Make commits of logical units.
-     <itemizedlist>
-      <listitem>
-       <para>
-        If you removed pkgs, made some major NixOS changes etc., write about them in <command>nixos/doc/manual/release-notes/rl-unstable.xml</command>.
-       </para>
-      </listitem>
-     </itemizedlist>
-    </para>
-   </listitem>
-   <listitem>
-    <para>
-     Check for unnecessary whitespace with <command>git diff --check</command> before committing.
-    </para>
-   </listitem>
-   <listitem>
-    <para>
-     Format the commit in a following way:
-    </para>
-<programlisting>
-(pkg-name | nixos/&lt;module>): (from -> to | init at version | refactor | etc)
-Additional information.
-</programlisting>
-    <itemizedlist>
-     <listitem>
-      <para>
-       Examples:
-       <itemizedlist>
-        <listitem>
-         <para>
-          <command>nginx: init at 2.0.1</command>
-         </para>
-        </listitem>
-        <listitem>
-         <para>
-          <command>firefox: 54.0.1 -> 55.0</command>
-         </para>
-        </listitem>
-        <listitem>
-         <para>
-          <command>nixos/hydra: add bazBaz option</command>
-         </para>
-        </listitem>
-        <listitem>
-         <para>
-          <command>nixos/nginx: refactor config generation</command>
-         </para>
-        </listitem>
-       </itemizedlist>
-      </para>
-     </listitem>
-    </itemizedlist>
-   </listitem>
-   <listitem>
-    <para>
-     Test your changes. If you work with
-     <itemizedlist>
-      <listitem>
-       <para>
-        nixpkgs:
-        <itemizedlist>
-         <listitem>
-          <para>
-           update pkg ->
-           <itemizedlist>
-            <listitem>
-             <para>
-              <command>nix-env -i pkg-name -f &lt;path to your local nixpkgs folder&gt;</command>
-             </para>
-            </listitem>
-           </itemizedlist>
-          </para>
-         </listitem>
-         <listitem>
-          <para>
-           add pkg ->
-           <itemizedlist>
-            <listitem>
-             <para>
-              Make sure it's in <command>pkgs/top-level/all-packages.nix</command>
-             </para>
-            </listitem>
-            <listitem>
-             <para>
-              <command>nix-env -i pkg-name -f &lt;path to your local nixpkgs folder&gt;</command>
-             </para>
-            </listitem>
-           </itemizedlist>
-          </para>
-         </listitem>
-         <listitem>
-          <para>
-           <emphasis>If you don't want to install pkg in you profile</emphasis>.
-           <itemizedlist>
-            <listitem>
-             <para>
-              <command>nix-build -A pkg-attribute-name &lt;path to your local nixpkgs folder&gt;/default.nix</command> and check results in the folder <command>result</command>. It will appear in the same directory where you did <command>nix-build</command>.
-             </para>
-            </listitem>
-           </itemizedlist>
-          </para>
-         </listitem>
-         <listitem>
-          <para>
-           If you did <command>nix-env -i pkg-name</command> you can do <command>nix-env -e pkg-name</command> to uninstall it from your system.
-          </para>
-         </listitem>
-        </itemizedlist>
-       </para>
-      </listitem>
-      <listitem>
-       <para>
-        NixOS and its modules:
-        <itemizedlist>
-         <listitem>
-          <para>
-           You can add new module to your NixOS configuration file (usually it's <command>/etc/nixos/configuration.nix</command>). And do <command>sudo nixos-rebuild test -I nixpkgs=&lt;path to your local nixpkgs folder&gt; --fast</command>.
-          </para>
-         </listitem>
-        </itemizedlist>
-       </para>
-      </listitem>
-     </itemizedlist>
-    </para>
-   </listitem>
-   <listitem>
-    <para>
-     If you have commits <command>pkg-name: oh, forgot to insert whitespace</command>: squash commits in this case. Use <command>git rebase -i</command>.
-    </para>
-   </listitem>
-   <listitem>
-    <para>
-     Rebase you branch against current <command>master</command>.
-    </para>
-   </listitem>
-  </itemizedlist>
- </section>
- <section xml:id="submitting-changes-submitting-changes">
-  <title>Submitting changes</title>
-
-  <itemizedlist>
-   <listitem>
-    <para>
-     Push your changes to your fork of nixpkgs.
-    </para>
-   </listitem>
-   <listitem>
-    <para>
-     Create pull request:
-     <itemizedlist>
-      <listitem>
-       <para>
-        Write the title in format <command>(pkg-name | nixos/&lt;module>): improvement</command>.
-        <itemizedlist>
-         <listitem>
-          <para>
-           If you update the pkg, write versions <command>from -> to</command>.
-          </para>
-         </listitem>
-        </itemizedlist>
-       </para>
-      </listitem>
-      <listitem>
-       <para>
-        Write in comment if you have tested your patch. Do not rely much on <command>TravisCI</command>.
-       </para>
-      </listitem>
-      <listitem>
-       <para>
-        If you make an improvement, write about your motivation.
-       </para>
-      </listitem>
-      <listitem>
-       <para>
-        Notify maintainers of the package. For example add to the message: <command>cc @jagajaga @domenkozar</command>.
-       </para>
-      </listitem>
-     </itemizedlist>
-    </para>
-   </listitem>
-  </itemizedlist>
- </section>
- <section xml:id="submitting-changes-pull-request-template">
-  <title>Pull Request Template</title>
-
-  <para>
-   The pull request template helps determine what steps have been made for a contribution so far, and will help guide maintainers on the status of a change. The motivation section of the PR should include any extra details the title does not address and link any existing issues related to the pull request.
-  </para>
-
-  <para>
-   When a PR is created, it will be pre-populated with some checkboxes detailed below:
-  </para>
-
-  <section xml:id="submitting-changes-tested-with-sandbox">
-   <title>Tested using sandboxing</title>
-
-   <para>
-    When sandbox builds are enabled, Nix will setup an isolated environment for each build process. It is used to remove further hidden dependencies set by the build environment to improve reproducibility. This includes access to the network during the build outside of <function>fetch*</function> functions and files outside the Nix store. Depending on the operating system access to other resources are blocked as well (ex. inter process communication is isolated on Linux); see <link
-      xlink:href="https://nixos.org/nix/manual/#conf-sandbox">sandbox</link> in Nix manual for details.
-   </para>
-
-   <para>
-    Sandboxing is not enabled by default in Nix due to a small performance hit on each build. In pull requests for <link
-        xlink:href="https://github.com/NixOS/nixpkgs/">nixpkgs</link> people are asked to test builds with sandboxing enabled (see <literal>Tested using sandboxing</literal> in the pull request template) because in<link
-        xlink:href="https://nixos.org/hydra/">https://nixos.org/hydra/</link> sandboxing is also used.
-   </para>
-
-   <para>
-    Depending if you use NixOS or other platforms you can use one of the following methods to enable sandboxing <emphasis role="bold">before</emphasis> building the package:
-    <itemizedlist>
-     <listitem>
-      <para>
-       <emphasis role="bold">Globally enable sandboxing on NixOS</emphasis>: add the following to <filename>configuration.nix</filename>
-<screen>nix.useSandbox = true;</screen>
-      </para>
-     </listitem>
-     <listitem>
-      <para>
-       <emphasis role="bold">Globally enable sandboxing on non-NixOS platforms</emphasis>: add the following to: <filename>/etc/nix/nix.conf</filename>
-<screen>sandbox = true</screen>
-      </para>
-     </listitem>
-    </itemizedlist>
-   </para>
-  </section>
-
-  <section xml:id="submitting-changes-platform-diversity">
-   <title>Built on platform(s)</title>
-
-   <para>
-    Many Nix packages are designed to run on multiple platforms. As such, it's important to let the maintainer know which platforms your changes have been tested on. It's not always practical to test a change on all platforms, and is not required for a pull request to be merged. Only check the systems you tested the build on in this section.
-   </para>
-  </section>
-
-  <section xml:id="submitting-changes-nixos-tests">
-   <title>Tested via one or more NixOS test(s) if existing and applicable for the change (look inside nixos/tests)</title>
-
-   <para>
-    Packages with automated tests are much more likely to be merged in a timely fashion because it doesn't require as much manual testing by the maintainer to verify the functionality of the package. If there are existing tests for the package, they should be run to verify your changes do not break the tests. Tests only apply to packages with NixOS modules defined and can only be run on Linux. For more details on writing and running tests, see the <link
-        xlink:href="https://nixos.org/nixos/manual/index.html#sec-nixos-tests">section in the NixOS manual</link>.
-   </para>
-  </section>
-
-  <section xml:id="submitting-changes-tested-compilation">
-   <title>Tested compilation of all pkgs that depend on this change using <command>nix-review</command></title>
-
-   <para>
-    If you are updating a package's version, you can use nix-review to make sure all packages that depend on the updated package still compile correctly. The <command>nix-review</command> utility can look for and build all dependencies either based on uncommited changes with the <literal>wip</literal> option or specifying a github pull request number.
-   </para>
-
-   <para>
-    review changes from pull request number 12345:
-<screen>nix-shell -p nix-review --run "nix-review pr 12345"</screen>
-   </para>
-
-   <para>
-    review uncommitted changes:
-<screen>nix-shell -p nix-review --run "nix-review wip"</screen>
-   </para>
-  </section>
-
-  <section xml:id="submitting-changes-tested-execution">
-   <title>Tested execution of all binary files (usually in <filename>./result/bin/</filename>)</title>
-
-   <para>
-    It's important to test any executables generated by a build when you change or create a package in nixpkgs. This can be done by looking in <filename>./result/bin</filename> and running any files in there, or at a minimum, the main executable for the package. For example, if you make a change to <package>texlive</package>, you probably would only check the binaries associated with the change you made rather than testing all of them.
-   </para>
-  </section>
-
-  <section xml:id="submitting-changes-contribution-standards">
-   <title>Meets Nixpkgs contribution standards</title>
-
-   <para>
-    The last checkbox is fits <link
-        xlink:href="https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md">CONTRIBUTING.md</link>. The contributing document has detailed information on standards the Nix community has for commit messages, reviews, licensing of contributions you make to the project, etc... Everyone should read and understand the standards the community has for contributing before submitting a pull request.
-   </para>
-  </section>
- </section>
- <section xml:id="submitting-changes-hotfixing-pull-requests">
-  <title>Hotfixing pull requests</title>
-
-  <itemizedlist>
-   <listitem>
-    <para>
-     Make the appropriate changes in you branch.
-    </para>
-   </listitem>
-   <listitem>
-    <para>
-     Don't create additional commits, do
-     <itemizedlist>
-      <listitem>
-       <para>
-        <command>git rebase -i</command>
-       </para>
-      </listitem>
-      <listitem>
-       <para>
-        <command>git push --force</command> to your branch.
-       </para>
-      </listitem>
-     </itemizedlist>
-    </para>
-   </listitem>
-  </itemizedlist>
- </section>
- <section xml:id="submitting-changes-commit-policy">
-  <title>Commit policy</title>
-
-  <itemizedlist>
-   <listitem>
-    <para>
-     Commits must be sufficiently tested before being merged, both for the master and staging branches.
-    </para>
-   </listitem>
-   <listitem>
-    <para>
-     Hydra builds for master and staging should not be used as testing platform, it's a build farm for changes that have been already tested.
-    </para>
-   </listitem>
-   <listitem>
-    <para>
-     When changing the bootloader installation process, extra care must be taken. Grub installations cannot be rolled back, hence changes may break people's installations forever. For any non-trivial change to the bootloader please file a PR asking for review, especially from @edolstra.
-    </para>
-   </listitem>
-  </itemizedlist>
-
-  <section xml:id="submitting-changes-master-branch">
-   <title>Master branch</title>
-   <para>
-    The <literal>master</literal> branch is the main development branch. 
-    It should only see non-breaking commits that do not cause mass rebuilds.
-   </para>
-  </section>
-
-  <section xml:id="submitting-changes-staging-branch">
-   <title>Staging branch</title>
-   <para>
-    The <literal>staging</literal> branch is a development branch where mass-rebuilds go. 
-    It should only see non-breaking mass-rebuild commits. 
-    That means it is not to be used for testing, and changes must have been well tested already.
-    If the branch is already in a broken state, please refrain from adding extra new breakages.
-   </para>
-  </section>
-
-  <section xml:id="submitting-changes-staging-next-branch">
-   <title>Staging-next branch</title>
-   <para>
-    The <literal>staging-next</literal> branch is for stabilizing mass-rebuilds submitted to the <literal>staging</literal> branch prior to merging them into <literal>master</literal>. 
-    Mass-rebuilds should go via the <literal>staging</literal> branch. 
-    It should only see non-breaking commits that are fixing issues blocking it from being merged into the <literal>master </literal> branch.
-   </para>  
-   <para>
-    If the branch is already in a broken state, please refrain from adding extra new breakages. Stabilize it for a few days and then merge into master.
-   </para>
-  </section>
-
-  <section xml:id="submitting-changes-stable-release-branches">
-   <title>Stable release branches</title>
-
-   <itemizedlist>
-    <listitem>
-     <para>
-      If you're cherry-picking a commit to a stable release branch, always use <command>git cherry-pick -xe</command> and ensure the message contains a clear description about why this needs to be included in the stable branch.
-     </para>
-     <para>
-      An example of a cherry-picked commit would look like this:
-     </para>
-<screen>
-nixos: Refactor the world.
-
-The original commit message describing the reason why the world was torn apart.
-
-(cherry picked from commit abcdef)
-Reason: I just had a gut feeling that this would also be wanted by people from
-the stone age.
-</screen>
-    </listitem>
-   </itemizedlist>
-  </section>
- </section>
-</chapter>

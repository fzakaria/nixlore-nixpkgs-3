From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Getting more developers to contribute to Nixpkgs documentation
Date: Sat, 08 Nov 2014 21:24:39 +0000
Message-ID: <1960.c62279421@nixpkgs.nixlore.dev>
In-Reply-To: <1960@nixpkgs.nixlore.dev>
References: <1960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1960#issuecomment-62279421
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's somewhere in following section:
```

<variablelist>
  <title>
    Extra parameters supported by buildPythonPackage.
    Everything from mkDerivation function is supported.
  </title>

  <varlistentry>
    <term><varname>namePrefix</varname></term>
    <listitem>
      Prefix prepended to <varname>${name}</varname> parameter.
      Defaults "python3.3-${name}" for Python 3.3, etc. Set it to
      <literal>namePrefix = "";</literal>
      if you're packaging an application or a command line tool.
    </listitem>

    <term><varname>disabled</varname></term>
    <listitem>
      If <varname>true</varname>, package is not build for
      particular python interpreter version. Grep around
      <filename>pkgs/top-level/python-packages.nix</filename>
      for examples.
    </listitem>

    <term><varname>setupPyInstallFlags</varname></term>
    <listitem>
      List of flags passed to setup.py install command.
    </listitem>

    <term><varname>setupPyBuildFlags</varname></term>
    <listitem>
      List of flags passed to setup.py build command.
    </listitem>

    <term><varname>pythonPath</varname></term>
    <listitem>
      List of packages to be added into $PYTHONPATH.
      Packages in pythonPath are not propagated into user environment.

      TODO: this could be removed, is there a use case?
    </listitem>

    <term><varname>preShellHook</varname></term>
    <listitem>
      Hook to execute commands before <varname>shellHook</varname>.
    </listitem>

    <term><varname>postShellHook</varname></term>
    <listitem>
      Hook to execute commands after <varname>shellHook</varname>.
    </listitem>

    <term><varname>distutilsExtraCfg</varname></term>
    <listitem>
      Extra lines passed to <varname>[easy_install]</varname> section of
      <varname>distutils.cfg</varname> (acts as global setup.cfg
      configuration).
    </listitem>
  </varlistentry>

</variablelist>
```

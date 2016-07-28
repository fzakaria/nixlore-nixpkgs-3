From: "artuuge" <artuuge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpp_ethereum: init at 1.2.9
Date: Thu, 28 Jul 2016 22:58:29 +0000
Message-ID: <16600.c236049884@nixpkgs.nixlore.dev>
In-Reply-To: <16600@nixpkgs.nixlore.dev>
References: <16600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16600#issuecomment-236049884
X-GitHub-Login: artuuge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for accepting the pull request.

I have experimented a little further with the `cpp_ethereum` package, and `ethminer` is running fine on the NVIDIA GPU of my computer, Quadro 2000m. The easiest way to check it is to execute `eth -j` in one terminal window, and to launch `ethminer -G` in another. I have also tested the `ethminer` in combination with the Parity browser and they are compatible. The Solidity compiler `solc` works as well, for example, in combination with Truffle.

The GUI part is somewhat problematic because of a Heisenbug in `mix-ide`:

http://ethdocs.org/en/latest/contracts-and-transactions/mix.html
https://github.com/ethereum/webthree-umbrella/issues/565
https://gitter.im/ethereum/mix/archives/2016/06/07

I was nonetheless able to run `mix-ide` with mesa driver and Qt-5.7.0 or Qt-5.6.1-1:
``` bash
nix-shell -p cpp_ethereum_mesa
mix-ide
```
where `cpp_ethereum_mesa` is the `cpp_etehreum` package with GUI enabled and with the required Qt environment attached, see:

https://github.com/artuuge/nixpkgs/tree/ethereum_mix_ide

For some reason if I enable the nvidia driver in /etc/nixos/configuration.nix:
``` nix
{
  services.xserver.videoDrivers = [ "nvidia" ];
}
```
`mix-ide` yields a segmentation fault at start up:
```
WARNING: This project is using the experimental QML API extensions for QtWebEngine and is therefore tied to a specific QtWebEngine release.
WARNING: The experimental API will change from version to version, or even be removed. You have been warned!

[0725/112516:ERROR:browser_main_loop.cc(217)] Running without the SUID sandbox! See https://chromium.googlesource.com/chromium/src/+/master/docs/linux_suid_sandbox_development.md for more information on developing with the sandbox on.
Layout must be attached to Item elements
Layout must be attached to Item elements
Both point size and pixel size set. Using pixel size.
qml: [{"id":0,"jsonrpc":"2.0","method":"eth_accounts","params":[]}]
qml: [{"id":1,"jsonrpc":"2.0","method":"eth_gasPrice","params":[]}]
qrc:/qml/DeployContractStep.qml:214: TypeError: Cannot read property 'blocks' of undefined
<Unknown File>: QML QQuickLayoutAttached: Binding loop detected for property "preferredWidth"
<Unknown File>: QML QQuickLayoutAttached: Binding loop detected for property "preferredWidth"
<Unknown File>: QML QQuickLayoutAttached: Binding loop detected for property "preferredWidth"
Segmentation fault
```
To be a little more precise, the error is caused by a stack overflow.

At the same time this is not really crucial for working with the C++ implementation of Ethereum since there are many other options:

https://solidity.readthedocs.io/en/latest/

The `mix-ide` project is currently discontinued, and the `develop` branch of the GitHub
repository `ethereum/webthree-umbrella` does not contain a link to `ethereum/mix`.
